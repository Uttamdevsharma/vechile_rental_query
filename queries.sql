-- JOIN
SELECT 
  b.booking_id,
  u.name,
  v.name,
  b.start_date,
  b.end_date,
  b.status
FROM bookings AS b
INNER JOIN users AS u ON b.user_id = u.user_id
INNER JOIN vehicles AS v ON  b.vehicle_id = v.vehicle_id   



-- EXISTS






