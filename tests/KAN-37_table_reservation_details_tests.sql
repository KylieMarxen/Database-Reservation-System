-- ------------------------------------------
-- TASK 8.2 - test and verify table reservation details (KAN-37)
-- ------------------------------------------

-- NEW TESTS for user story 8

-- user story 8: test 1 - details for an existing table and date, in time order
-- expected: 2 rows - 5 pm Lucia Caminos (party 2, Booked),
--                    7 pm Jason Duval (party 2, Booked)
select * from vw_table_reservations
where table_number = 1 and res_date = '2026-11-13'
order by res_time;

-- user story 8: test 2 - change Jason Duval's reservation to 9 pm, party of 1
-- expected: 1 row affected
update Reservation
set res_time = '21:00:00', party_size = 1
where reservation_id = 2;

-- user story 8: test 3 - the change shows up in the results
-- expected: 2 rows - 5 pm Lucia Caminos (party 2),
--                    9 pm Jason Duval (party 1)
select * from vw_table_reservations
where table_number = 1 and res_date = '2026-11-13'
order by res_time;

-- user story 8: test 4 - canceled reservation shows the correct status
-- expected: 1 row - 9 pm Jason Duval (party 3, Cancelled)
select * from vw_table_reservations
where table_number = 7 and res_date = '2026-11-14'
order by res_time;

-- user story 8: test 5 - table with no reservations that day
-- expected: no rows (table 2 has nothing on nov 14)
select * from vw_table_reservations
where table_number = 2 and res_date = '2026-11-14'
order by res_time;