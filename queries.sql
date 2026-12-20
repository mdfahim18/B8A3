-- EventHive Database
-- Database: PostgreSQL
-- Tables: users, events, bookings

-- Query 1
-- Booking history: every booking with attendee name and event title.
-- INNER JOIN across all three tables, booking ID ascending.

SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  e.id AS event_id,
  e.title AS event_title,
  b.tickets_booked,
  b.total_price,
  b.status
FROM
  bookings As b
  INNER JOIN users AS u ON b.attendee_id = u.id
  INNER JOIN events AS e ON b.event_id = e.id
ORDER BY b.id ASC;

-- Query 2
-- Events that have never received any booking (no row in bookings).
-- NOT EXISTS keeps an event out of the result if even one booking points to it,
-- whether that booking is confirmed or cancelled.

SELECT
  e.id AS event_id,
  e.title AS title,
  e.category AS category
FROM
  events AS e
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      bookings AS b
    WHERE
      e.id = b.event_id
  )
ORDER BY
  e.id ASC;

-- Query 3
-- Find available tech events starting on or after February 1, 2027 at 09:00 Dhaka time.
-- Filter by category, available seats, and event date.
-- Sort by event date and event ID in ascending order.

SELECT
  e.id AS event_id,
  e.title,
  e.available_seats,
  e.price
FROM
  events AS e
WHERE
  e.category = 'tech'
  AND e.date >= TIMESTAMPTZ '2027-02-01 09:00:00+06'
  AND e.available_seats > 0
ORDER BY
  e.date ASC,
  e.id ASC;


-- Query 4
-- Ticket sales and revenue from confirmed bookings.
-- Show events with more than two confirmed bookings.

SELECT
  e.id AS event_id,
  e.title,
  COUNT(*) AS confirmed_bookings,
  SUM(b.tickets_booked) AS tickets_sold,
  SUM(b.total_price) AS revenue
FROM
  events AS e
  INNER JOIN bookings AS b ON e.id = b.event_id
WHERE
  b.status = 'confirmed'
GROUP BY
  e.id,
  e.title
HAVING
  COUNT(b.id) > 2
ORDER BY
  revenue DESC,
  e.id ASC;
