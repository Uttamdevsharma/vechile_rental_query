-- JOIN
SELECT 
  b.booking_id,
  u.name AS customer_name,
  v.name AS vehicle_name,
  b.start_date,
  b.end_date,
  b.status
FROM bookings AS b
INNER JOIN users AS u ON b.user_id = u.user_id
INNER JOIN vehicles AS v ON  b.vehicle_id = v.vehicle_id   



-- EXISTS
SELECT *
FROM vehicles AS v  
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings AS b
  WHERE b.vehicle_id = v.vehicle_id
)


-- WHERE 
SELECT * 
FROM vehicles
WHERE status = 'available' AND type = 'car'


-- GROUP BY and HAVING
SELECT 
  v.name AS vehicle_name,
  COUNT(*) AS total_bookings
FROM vehicles AS v
INNER JOIN  bookings AS b ON b.vehicle_id = v.vehicle_id
GROUP BY v.name
HAVING COUNT(*) > 2 


