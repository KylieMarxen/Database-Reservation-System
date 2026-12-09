-- Task 7.1 Daily reservation summary for all dates
use tableready;

-- Daily reservation summary for all dates
SELECT
    res_date AS reservation_date,
    COUNT(*) AS total_reservations,
    SUM(CASE
        WHEN status = 'Booked' THEN 1 ELSE 0
    END) AS booked_reservations,
    SUM(CASE
        WHEN status = 'Cancelled' THEN 1 ELSE 0
    END) AS cancelled_reservations
FROM Reservation
GROUP BY res_date
ORDER BY res_date;

