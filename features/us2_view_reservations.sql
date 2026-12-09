SELECT
    c.first_name,
    c.last_name,
    DATE_FORMAT(r.res_date, '%Y-%m-%d') AS res_date,
    r.res_time,
    r.party_size,
    t.table_number,
    r.status
FROM Reservation r
JOIN Customer c ON c.customer_id = r.customer_id
JOIN RestaurantTable t ON t.table_id = r.table_id
ORDER BY r.res_date, r.res_time;