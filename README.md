Vehicle Rental System Database (PostgreSQL)

📌 Overview

This project defines a relational database schema for a Vehicle Rental Management System using PostgreSQL.
It includes table definitions, enum types, sample data insertion, and common queries for managing users, vehicles, and bookings.

The database is designed with data integrity, normalization, and real-world use cases in mind.

🛠️ Technologies Used

PostgreSQL

🧱 Database Structure

1️⃣ User Management

Handles system users such as Admins and Customers.

Enum
user_role_enum → ('Admin', 'Customer')

Table: users
Column Type Description
user_id SERIAL (PK) Unique user ID
name VARCHAR(100) User name
email VARCHAR(150) Unique email
password VARCHAR(200) Encrypted password
phone_number VARCHAR(15) Contact number
user_role ENUM Role of the user

2️⃣ Vehicle Management

Stores details of vehicles available for rent.

Enums
vehicle_type_enum → ('car', 'bike', 'truck')
vehicle_available_enum → ('available', 'rented', 'maintenance')

Table: vehicles
Column Type Description
vehicle_id SERIAL (PK) Unique vehicle ID
name VARCHAR(150) Vehicle name
type ENUM Vehicle type
registration_number VARCHAR(150) Registration number
price_per_day INT Rental price per day
available_status ENUM Current availability

3️⃣ Booking Management

Tracks vehicle bookings made by users.

Enum
bookings_status_enum → ('pending', 'confirmed', 'completed', 'cancelled')

Table: bookings
Column Type Description
booking_id SERIAL (PK) Booking ID
user_id INT (FK) References users(user_id)
vehicle_id INT (FK) References vehicles(vehicle_id)
start_date TIMESTAMP Booking start
end_date TIMESTAMP Booking end
booking_status ENUM Booking status
total_cost INT Total rental cost

🔗 Relationships

users ↔ bookings → One user can have many bookings

vehicles ↔ bookings → One vehicle can be booked multiple times

Enforced using Foreign Keys
