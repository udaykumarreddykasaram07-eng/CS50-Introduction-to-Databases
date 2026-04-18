# Design Document

By Uday Kumar Reddy

Video overview: <https://youtu.be/-OX2jI_Z3bQ>

## Scope

### What is the purpose of your database?
This database powers a **Hotel Management System** that helps hotel staff manage reservations, guests, rooms, payments, and housekeeping operations. It ensures data integrity, prevents double-bookings, and supports analytical reporting for business decisions.

### Which people, places, things, etc. are you including in the scope of your database?
- **Hotels**: Physical properties with address and rating
- **Room Types**: Categories like "Standard" or "Suite" with pricing
- **Rooms**: Individual units with status (available, occupied, cleaning)
- **Guests**: Personal info, contact details, loyalty status
- **Reservations**: Bookings with check-in/out dates and status
- **Payments**: Transactions linked to reservations
- **Housekeeping Logs**: Cleaning records for rooms

### Which people, places, things, etc. are *outside* the scope of your database?
- Online booking website/frontend
- Staff payroll or HR systems
- Door lock integration
- Marketing or email campaigns
- Multi-currency support

## Functional Requirements

### What should a user be able to do with your database?
- Check room availability for specific dates
- Create, update, or cancel reservations
- Check guests in/out of rooms
- Record payments and refunds
- View current occupancy and revenue reports
- Track housekeeping status of rooms

### What's beyond the scope of what a user should be able to do with your database?
- Modify room prices dynamically based on demand (requires external logic)
- Send automated emails/SMS to guests
- Integrate with third-party travel sites (e.g., Booking.com)

## Representation

### Entities

#### Which entities will you choose to represent in your database?
We model 7 core entities: `hotels`, `room_types`, `rooms`, `guests`, `reservations`, `payments`, and `housekeeping_logs`.

#### What attributes will those entities have?
- `hotels`: id, name, address, city, country, star_rating
- `room_types`: id, name, description, base_price, max_occupancy
- `rooms`: id, hotel_id, room_type_id, room_number, status
- `guests`: id, first_name, last_name, email, phone, loyalty_tier
- `reservations`: id, guest_id, room_id, check_in, check_out, status
- `payments`: id, reservation_id, amount, payment_date, method, status
- `housekeeping_logs`: id, room_id, staff_name, cleaned_at, notes

#### Why did you choose the types you did?
- **`INTEGER`** for IDs and counts (efficient, sortable)
- **`TEXT`** for names, descriptions, and variable-length strings
- **`REAL`** for monetary values (SQLite doesn’t have `DECIMAL`)
- **`DATE`/`DATETIME`** for time-based operations

#### Why did you choose the constraints you did?
- `PRIMARY KEY` ensures uniqueness
- `FOREIGN KEY` enforces referential integrity
- `CHECK` prevents invalid states (e.g., `check_out > check_in`)
- `NOT NULL` ensures required data is present
- `UNIQUE` on `guests.email` avoids duplicate accounts

### Relationships

![Hotel Management ER Diagram](er_diagram.png)

The diagram above shows:
- **One hotel** has **many rooms**
- **One room type** defines **many rooms**
- **One guest** makes **many reservations**
- **One room** is booked in **many reservations** (over time)
- **One reservation** has **many payments**
- **One room** has **many housekeeping logs**

All relationships use foreign keys to maintain data consistency.

## Optimizations

### Which optimizations (e.g., indexes, views) did you create? Why?

**Indexes**:
- `CREATE INDEX idx_rooms_hotel_status ON rooms(hotel_id, status);`
  → Speeds up room availability checks per hotel
- `CREATE INDEX idx_reservations_dates ON reservations(check_in, check_out);`
  → Optimizes date-range queries for bookings
- `CREATE INDEX idx_guests_email ON guests(email);`
  → Fast guest lookup by email

**Views**:
- `current_stays`: Shows guests currently checked in
- `room_availability`: Lists available rooms by date
- `revenue_summary`: Aggregates monthly revenue

These reduce complex query logic for end users and improve performance.

## Limitations

### What are the limitations of your design?
- No support for **group bookings** (e.g., weddings)
- **No dynamic pricing** based on demand or season
- **No integration** with external systems (POS, door locks)
- **Single currency** assumed

### What might your database not be able to represent very well?
- **Walk-in guests** without prior reservation (requires real-time room assignment logic)
- **Partial-day stays** (e.g., 2-hour bookings) — our system uses full-day `DATE`

However, these can be added in future versions without breaking the core schema.
