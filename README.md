# Restaurant Reservation System

**Database Integration Final Project — The NULL Exceptions**

A MySQL-based restaurant reservation system that stores customer, restaurant table, and reservation data. The project demonstrates reservation creation, viewing, updates, cancellation, table availability, double-booking prevention, daily reservation summaries, and table-specific reservation details.

## Team Members

- Kylie Marxen — Team Lead
- Stephanie Gutierrez
- Kevin McCay

## Project Overview

The system is designed to help restaurant staff manage reservations and identify available tables. The SQL implementation includes a relational schema, foreign keys and validation constraints, triggers, a generated column and unique index for active bookings, reporting queries, and a view for table reservation details.

This repository contains **SQL scripts for a database project**; it does not include a web or mobile reservation interface.

## Technology

- MySQL (MySQL 8.0.16 or later recommended for enforced `CHECK` constraints)
- MySQL Workbench (for running and inspecting the SQL scripts)
- GitHub (version control and project organization)

## Database Design

The `tableready` database contains three main tables:

| Table | Purpose | Primary key |
| --- | --- | --- |
| `Customer` | Stores customer names, phone numbers, and optional email addresses | `customer_id` |
| `RestaurantTable` | Stores restaurant table numbers and seating capacities | `table_id` |
| `Reservation` | Associates a customer with a table, date, time, party size, and reservation status | `reservation_id` |

`Reservation.customer_id` references `Customer.customer_id`, and `Reservation.table_id` references `RestaurantTable.table_id`. Each customer and table can be associated with multiple reservations.

### Validation and booking rules

- Customer phone numbers and restaurant table numbers must be unique.
- A reservation must reference an existing customer and table.
- Required reservation fields cannot be `NULL`.
- Party size must be at least 1 and must not exceed the selected table's capacity.
- Reservation times must fall between `10:00:00` and `22:00:00`.
- Reservation status is `Booked` or `Cancelled`; new reservations default to `Booked`.
- `uq_active_reservation` prevents multiple **Booked** reservations for the same **table, date, and exact start time**. Canceled reservations do not block that exact slot.

**Limitation:** The project does not model reservation duration, so it does **not** prevent overlaps between different start times (for example, 7:00 PM and 7:30 PM at the same table).

## User Stories

| User story | Functionality | Main feature file |
| --- | --- | --- |
| US1 | Create a reservation | `features/us1_create_reservation.sql` |
| US2 | View reservations | `features/us2_view_reservations.sql` |
| US3 | Update reservation date, time, party size, or table | `features/us3_update_reservation.sql` |
| US4 | Cancel a reservation | `features/us4_cancel_reservation.sql` |
| US5 | View available tables and filter by party size | `features/us5_table_availability.sql`, `features/us5_party_size_filtering.sql` |
| US6 | Prevent double bookings | `setup/03_active_booking_constraint.sql`, `features/us6_prevent_double_booking.sql` |
| US7 | View daily reservation counts | `features/us7_daily_reservation_counts.sql` |
| US8 | View reservations for a selected table | `features/us8_table_reservation_details.sql` |

## Repository Structure

```text
Database-Reservation-System/
├── setup/
│   ├── 01_reset_and_create_schema.sql
│   ├── 02_load_sample_data.sql
│   ├── 03_active_booking_constraint.sql
│   ├── 04_update_capacity_trigger.sql
│   └── README.md
├── features/
│   ├── us1_create_reservation.sql
│   ├── us2_view_reservations.sql
│   ├── us3_update_reservation.sql
│   ├── us4_cancel_reservation.sql
│   ├── us5_table_availability.sql
│   ├── us5_party_size_filtering.sql
│   ├── us6_prevent_double_booking.sql
│   ├── us7_daily_reservation_counts.sql
│   └── us8_table_reservation_details.sql
├── tests/
│   ├── us1_create_reservation_tests.sql
│   ├── KAN-15_update_tests.sql
│   ├── KAN-20_cancellation_tests.sql
│   ├── KAN-29_table_availability_tests.sql
│   ├── KAN-30_test_double_booking.sql
│   ├── KAN-32_cancellation_rebooking_tests.sql
│   ├── KAN_35_Test_Daily_Reservation_Counts (1).sql
│   └── KAN-37_table_reservation_details_tests.sql
├── verification/
│   └── 05_verify_setup.sql
├── archive/
├── Sprint3/
└── Sprint 4/
```

The `archive/`, `Sprint3/`, and `Sprint 4/` folders preserve earlier project work. **Do not execute those historical scripts as part of the consolidated setup.**

## Getting Started

### Prerequisites

1. Install and start a MySQL server.
2. Open MySQL Workbench and connect to the server.
3. Download or clone this repository and open its SQL files in Workbench.

### Important: setup resets the database

**`setup/01_reset_and_create_schema.sql` runs `DROP DATABASE IF EXISTS tableready`. It permanently deletes the existing `tableready` database and its data.** Use the setup process only with a disposable local/test database and back up anything important first.

### Step 1 — Create and initialize the database

In MySQL Workbench, open each file and execute the **entire script** in this exact order:

1. `setup/01_reset_and_create_schema.sql` — recreates `tableready`, creates `Customer`, `RestaurantTable`, and `Reservation`, and installs the insert-capacity trigger.
2. `setup/02_load_sample_data.sql` — inserts the sample customers, tables, and reservations.
3. `setup/03_active_booking_constraint.sql` — creates `active_booking` and its unique active-slot constraint.
4. `setup/04_update_capacity_trigger.sql` — installs the update-capacity trigger.

The sample-data script and active-booking constraint script are intended for **one run per fresh reset**. Rerunning them without resetting the database can cause duplicate-record or duplicate-column errors.

### Step 2 — Verify the setup

Run:

`verification/05_verify_setup.sql`

Expected results on a fresh database:

| Check | Expected result |
| --- | --- |
| Customers | 10 |
| Restaurant tables | 10 |
| Reservations | 12 |
| Booked reservations | 11 |
| Canceled reservations | 1 |
| Unique active-booking index | `uq_active_reservation` exists |
| Triggers | `trg_check_capacity` and `trg_check_capacity_update` exist |
| Duplicate active exact-slot query | 0 rows |

These are **expected** values from the checked-in sample data; they should be confirmed in MySQL Workbench.

### Step 3 — Create the User Story 8 view

Run:

`features/us8_table_reservation_details.sql`

This creates or replaces the `vw_table_reservations` view and displays an example query. **Run this before `tests/KAN-37_table_reservation_details_tests.sql`**, which depends on the view.

### Step 4 — Explore the features

The `features/` folder contains demonstrations for US1–US8. Read-only queries can be run without changing the data. Some scripts contain `INSERT` or `UPDATE` statements:

- `us1_create_reservation.sql` demonstrates a booking inside a transaction and rolls it back.
- `us3_update_reservation.sql` updates Reservation 3 and currently **persists changes** unless manually rolled back or the database is reset.
- `us4_cancel_reservation.sql` cancels Reservation 3 and currently **persists the cancellation** unless manually rolled back or the database is reset.
- `us8_table_reservation_details.sql` creates/replaces a view; it should be executed after database setup.

**For consistent demonstration results, reset to the original sample data before running data-dependent tests.** Do not run all feature files sequentially and assume later tests will still have their original expected results.

## Running the Tests

Tests are grouped by user story and original task identifiers:

| Test file | Purpose |
| --- | --- |
| `us1_create_reservation_tests.sql` | Valid reservation and invalid creation cases |
| `KAN-15_update_tests.sql` | Reservation update examples |
| `KAN-20_cancellation_tests.sql` | Cancellation demonstration |
| `KAN-29_table_availability_tests.sql` | Available-table and party-size-filtering tests |
| `KAN-30_test_double_booking.sql` | Valid, duplicate, and canceled-slot booking attempts |
| `KAN-32_cancellation_rebooking_tests.sql` | Cancellation followed by rebooking |
| `KAN_35_Test_Daily_Reservation_Counts (1).sql` | Daily reservation counts and an empty-date case |
| `KAN-37_table_reservation_details_tests.sql` | Reservation details view, updates, cancellation status, and empty-table case |

**Important testing notes:**

- Most tests assume the **original clean sample data**. Reset and rerun the four setup scripts when needed.
- Tests using `START TRANSACTION` and `ROLLBACK` should be executed in the same MySQL connection, without `COMMIT` between them.
- Some statements are deliberately expected to fail because they test database constraints. Execute these statements individually and verify the error; do not treat an expected rejection as a setup failure.
- In `KAN-30_test_double_booking.sql`, the valid and canceled INSERTs currently persist, and the duplicate INSERT is intentionally expected to fail. Run this test carefully on a disposable test database.
- `KAN-15_update_tests.sql` and `KAN-20_cancellation_tests.sql` currently modify reservations without automatically rolling back the changes.
- `KAN-37_table_reservation_details_tests.sql` requires `vw_table_reservations` to exist.

## Project Notes

- The original sample reservations are dated **November 13–14, 2026**. They are demonstration records, not live availability information.
- The original insert-capacity trigger rejects oversized parties indirectly by setting `party_size` to `NULL`, which conflicts with its `NOT NULL` constraint. The update-capacity trigger uses `SIGNAL SQLSTATE '45000'`.
- No application front end is included; project functionality is demonstrated through SQL statements, database constraints, and views.
- Historical files in `archive/` are retained for reference, not for installation.

## Team

**The NULL Exceptions**

Kylie Marxen · Stephanie Gutierrez · Kevin McCay
