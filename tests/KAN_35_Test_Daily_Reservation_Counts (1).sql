-- verify counts against the actual reservation records
Use tableready;

SELECT reservation_id, res_date, status 
FROM Reservation
WHERE res_date IN ('2026 -11-12', '2026-11-13')
ORDER BY res_date, reservation_id;

-- Verify a date with no reservations
SET @selected_date = '2026-12-25';

SELECT @selected_date AS reservation_date,
COUNT(*) AS total_reservations, 
COUNT(CASE WHEN status = 'Booked' THEN 1 END) AS booked_reservations,
COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) AS cancelled_reservations
FROM Reservation
WHERE res_date = @selected_date;