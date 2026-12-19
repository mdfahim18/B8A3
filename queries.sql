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
