# EventHive Event Management System

**Batch 8 | Assignment 3 | PostgreSQL**

## Project Overview

EventHive is a PostgreSQL database project for managing events, users and ticket bookings. It keeps track of event details, booking history, available seats and ticket sales.

The database contains three related tables and four SQL queries to handle the assignment requirements.

---

## Design Considerations

- The database has three tables: `users`, `events` and `bookings`.
- Users can have an `attendee` or `organizer` role.
- One organizer can create multiple events.
- A user can book the same event more than once.
- One booking can contain multiple tickets.
- Event titles are not unique.
- Booking status can be `confirmed` or `cancelled`.
- Cancelled bookings remain in the booking history.
- Ticket prices and booking totals use two decimal places.
- Primary keys, foreign keys and CHECK constraints are used to maintain data integrity.

---

## Database Tables

### Users Table

Stores attendee and organizer information.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required)
- `role` (attendee or organizer, default attendee)
- `created_at`, `updated_at`

### Events Table

Stores event details and seat information.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `title` (required)
- `description` (required)
- `category` (required)
- `date` (TIMESTAMPTZ, required)
- `location` (required)
- `total_seats` (greater than 0)
- `available_seats` (between 0 and total_seats)
- `price` (0 or more, two decimal places)
- `organizer_id` (Foreign Key referencing Users)
- `created_at`, `updated_at`

### Bookings Table

Stores ticket booking records and connects users with events.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing Events)
- `attendee_id` (Foreign Key referencing Users)
- `tickets_booked` (at least 1)
- `total_price` (0 or more, two decimal places)
- `status` (confirmed or cancelled, default confirmed)
- `created_at`, `updated_at`

---

## Table Relationships

| Relationship     | Forward | Reverse | Meaning                                                                                                      |
| ---------------- | ------- | ------- | ------------------------------------------------------------------------------------------------------------ |
| User → Events    | 1:N     | N:1     | One organizer can create multiple events. Each event has one organizer.                                      |
| User → Bookings  | 1:N     | N:1     | One user can make multiple bookings. Each booking belongs to one user.                                       |
| Event → Bookings | 1:N     | N:1     | One event can receive multiple bookings. Each booking belongs to one event.                                  |
| Users ↔ Events   | M:N     | M:N     | Users can book multiple events, and events can have bookings from multiple users through the bookings table. |

---

## ERD

[EventHive Entity Relationship Diagram] (https://drive.google.com/file/d/1iaTjmejADBPSPSF83FvcjbdABRmweeld/view?usp=sharing)

---

## queries.sql Explanation

All four queries are included in `queries.sql` in the required order.

### Query 1: INNER JOIN

**Requirement:**

Show every booking with attendee and event information, including cancelled bookings.

**Explanation:**

INNER JOIN connects the bookings table with users and events. All booking records are included and sorted by booking ID.

### Query 2: NOT EXISTS

**Requirement:**

Find events that have never received any booking.

**Explanation:**

NOT EXISTS checks whether an event has any matching booking. Even cancelled bookings count as booking history.

### Query 3: WHERE

**Requirement:**

Find available tech events starting on or after February 1, 2027, at 09:00 Dhaka time.

**Explanation:**

WHERE filters events by category, available seats and start time. The results are sorted by event date and event ID.

### Query 4: GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and show tickets sold and revenue.

**Explanation:**

WHERE removes cancelled bookings. GROUP BY groups bookings by event, while COUNT and SUM calculate bookings, tickets and revenue. HAVING keeps events with more than two confirmed bookings.

---

## Key Features

- Three-table relational database design
- Primary keys, foreign keys and constraints
- One-to-many and many-to-many relationships
- Booking history with cancellation support
- Ticket sales and revenue reports
- Use of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT and SUM
- Queries tested with the provided sample data

---

## Viva Video

[EventHive Viva Video](https://drive.google.com/drive/folders/1AX3IhQRGjpeR42hf1hs5YqYEJNy8zktz?usp=sharing)

---

## Conclusion

This project helped me practise relational database design and PostgreSQL queries using a practical event management system.
