# Vehicle Rental Database Queries

This file contains a set of SQL queries for managing and retrieving information from a vehicle rental database.

## Queries

### 1. Retrieve Booking Details with Customer and Vehicle Information

This query joins the `bookings`, `users`, and `vehicles` tables to retrieve detailed information about each booking, including the customer's name and the vehicle's name.

```sql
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
```

### 2. Find Available Vehicles

This query retrieves all vehicles that do not have any associated bookings, indicating they are available for rent.

```sql
-- EXISTS
SELECT *
FROM vehicles AS v
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings AS b
  WHERE b.vehicle_id = v.vehicle_id
)
```

### 3. Filter Vehicles by Status and Type

This query selects all vehicles that are currently 'available' and are of the 'car' type.

```sql
-- WHERE
SELECT *
FROM vehicles
WHERE status = 'available' AND type = 'car'
```

### 4. Find Vehicles with More Than Two Bookings

This query counts the number of bookings for each vehicle and returns only those vehicles that have been booked more than twice.

```sql
-- GROUP BY and HAVING
SELECT
  v.name AS vehicle_name,
  COUNT(*) AS total_bookings
FROM vehicles AS v
INNER JOIN  bookings AS b ON b.vehicle_id = v.vehicle_id
GROUP BY v.name
HAVING COUNT(*) > 2
```
