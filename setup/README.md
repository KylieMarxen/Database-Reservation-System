# The NULL Exceptions — Consolidated Database Setup (Sprint 3)

This folder is an **additive, organized setup** based on the SQL files in the uploaded Sprint 2 `main` branch. It does not replace the original Jira task files or add Sprint 3 table-availability functionality. It provides a reliable baseline for US5 and US6.

## Important: destructive first step

**`setup/01_reset_and_create_schema.sql` contains `DROP DATABASE IF EXISTS tableready;`.** This deletes ALL local data and database objects in `tableready`. Run it only against a disposable local/test database after backing up anything needed. Never run it against a shared or production database.

## Setup order in MySQL Workbench

Open the following files and execute each file **in full, in this exact order**, waiting for successful completion before moving on:

1. `setup/01_reset_and_create_schema.sql` — create database, Customer, RestaurantTable and Reservation, and the Sprint 1 BEFORE INSERT capacity trigger.
2. `setup/02_load_sample_data.sql` — insert 10 tables, 10 customers, and 12 reservation records. Assumes fresh empty tables; run only once per reset.
3. `setup/03_active_booking_constraint.sql` — add generated `active_booking` and unique constraint `uq_active_reservation` for active reservation slots. Run once after 02.
4. `setup/04_update_capacity_trigger.sql` — create the Sprint 2 BEFORE UPDATE trigger to reject party sizes above table capacity.
5. `verification/05_verify_setup.sql` — read-only verification; does not insert, update, or delete data.

Do **not** additionally execute `Final Project .sql`, `Restraunt_Final_Project (1).sql`, or `Kan-18_sample_data.sql` after using this setup. Those repeat schema creation/sample data and/or contain demo test statements. Likewise, do **not** run KAN-15 update examples, KAN-18 customer updates, KAN-20 cancellation, or `Cancellation_Tests.sql` as setup: they alter records or assume earlier changes.

## Expected verification results on a clean install

- `Customer`: **10** rows
- `RestaurantTable`: **10** rows
- `Reservation`: **12** rows (11 Booked, 1 Cancelled)
- `Reservation.active_booking`: present; `1` when status is Booked, `NULL` when Cancelled
- Index: `uq_active_reservation` on `(table_id, res_date, res_time, active_booking)`
- Triggers: `trg_check_capacity` (BEFORE INSERT), `trg_check_capacity_update` (BEFORE UPDATE)
- The active-conflict `HAVING COUNT(*) > 1` query returns **0 rows**

## What the constraints actually guarantee

The unique constraint prevents two **Booked** reservations for the **same table, exact date, and exact time**. It does not detect overlap between two different reservation start times. US5 availability should use the same exact-slot assumption unless the team defines a booking-duration rule.

The original Sprint 1 insert-capacity trigger signals invalid size by setting `NEW.party_size` to `NULL`, resulting in a NOT NULL failure. The Sprint 2 update trigger uses `SIGNAL SQLSTATE '45000'`. These existing behaviors are intentionally retained rather than changed during consolidation.

## Sprint 3 branch and pull request

Suggested branch: `feature/KAN-XX-consolidated-setup` (replace XX with the assigned Jira ID).

Only add this `setup/`, `verification/`, and README to your repository; **keep the existing SQL files** until the team confirms there are no external references. Later, if desired, you can archive obsolete combined scripts through a separate reviewed PR.

### Suggested Git commands (from the repository root)

```bash
git checkout main
git pull origin main
git checkout -b feature/KAN-XX-consolidated-setup
# Copy setup/, verification/, and this README.md into your repository
git add setup verification README.md
git commit -m "Consolidate reproducible database setup for Sprint 3"
git push -u origin feature/KAN-XX-consolidated-setup
```

## Source provenance

- `01`: Sprint 1 schema and INSERT capacity trigger from `Restraunt_Final_Project (1).sql`, stopping before KAN-14 test statements
- `02`: Sample data from `Kan-18_sample_data.sql`
- `03`: Generated column and unique constraint from `KAN-15_booking_constraints.sql`
- `04`: UPDATE capacity trigger from `KAN-15_reservation_updates.sql`
- `05`: New read-only checks to validate the integrated setup

**Verification limitation:** The scripts were reviewed for consistency with the uploaded source files, but were not run against a live MySQL server here. Run them in MySQL Workbench and capture the verification output before declaring the integration task complete.
