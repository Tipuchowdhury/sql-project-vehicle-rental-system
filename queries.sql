-- user enum role
CREATE TYPE user_role_enum AS ENUM ('Admin', 'Customer');

-- create user table
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password VARCHAR(200) NOT NULL,
  phone_number VARCHAR(15) NOT NULL,
  user_role user_role_enum NOT NULL
);
-- insert data into user table
INSERT INTO users (name, email, password, phone_number, user_role) VALUES
('Alice Johnson', 'alice@example.com', 'hashed_pass_1', '01711111111', 'Admin'),
('Bob Smith', 'bob@example.com', 'hashed_pass_2', '01722222222', 'Customer'),
('Charlie Brown', 'charlie@example.com', 'hashed_pass_3', '01733333333', 'Customer'),
('Diana Prince', 'diana@example.com', 'hashed_pass_4', '01744444444', 'Admin'),
('Ethan Hunt', 'ethan@example.com', 'hashed_pass_5', '01755555555', 'Customer'),
('Fiona Adams', 'fiona@example.com', 'hashed_pass_6', '01766666666', 'Customer'),
('George Miller', 'george@example.com', 'hashed_pass_7', '01777777777', 'Customer'),
('Hannah Lee', 'hannah@example.com', 'hashed_pass_8', '01788888888', 'Admin'),
('Ivan Petrov', 'ivan@example.com', 'hashed_pass_9', '01799999999', 'Customer'),
('Julia Roberts', 'julia@example.com', 'hashed_pass_10', '01800000000', 'Customer');

-- create enum for type of vehicle
CREATE TYPE vehicle_type_enum as ENUM ('car', 'bike', 'truck');
-- create enum for availble vehicle
CREATE TYPE vehicle_available_enum as ENUM ('available', 'rented', 'maintenance');

-- create vehicle table
CREATE TABLE vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  type vehicle_type_enum NOT NULL,
  registration_number VARCHAR(150) NOT NULL,
  price_per_day INT NOT NULL,
  available_status vehicle_available_enum NOT NULL
)
-- insert data into vehicle table
INSERT INTO vehicles
(name, type, registration_number, price_per_day, available_status)
VALUES
('Toyota Corolla', 'car', 'DHK-CA-1001', 3500, 'available'),
('Honda Civic', 'car', 'DHK-CA-1002', 4000, 'rented'),
('Suzuki Alto', 'car', 'DHK-CA-1003', 2500, 'available'),
('Yamaha R15', 'bike', 'DHK-BI-2001', 1200, 'available'),
('Honda CB Shine', 'bike', 'DHK-BI-2002', 900, 'maintenance'),
('Suzuki Gixxer', 'bike', 'DHK-BI-2003', 1100, 'rented'),
('Tata Ace', 'truck', 'DHK-TR-3001', 6000, 'available'),
('Isuzu NQR', 'truck', 'DHK-TR-3002', 7500, 'rented'),
('Mahindra Bolero Pickup', 'truck', 'DHK-TR-3003', 6500, 'maintenance'),
('Ford Ranger', 'truck', 'DHK-TR-3004', 8000, 'available');


CREATE TYPE bookings_status_enum AS ENUM
('pending', 'confirmed', 'completed', 'cancelled');

-- create booking table
CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(user_id),
  vehicle_id INT NOT NULL REFERENCES vehicles(vehicle_id),
  start_date TIMESTAMP DEFAULT NOW(),
  end_date TIMESTAMP NOT NULL,
  booking_status bookings_status_enum NOT NULL,
  total_cost INT NOT NULL
);

-- insert data into bookings table
INSERT INTO bookings
(user_id, vehicle_id, start_date, end_date, booking_status, total_cost)
VALUES
(1, 1, '2025-01-05 10:00', '2025-01-07 10:00', 'completed', 7000),
(2, 4, '2025-01-10 09:00', '2025-01-12 09:00', 'confirmed', 2400),
(3, 2, '2025-01-15 08:00', '2025-01-18 08:00', 'completed', 12000),
(4, 7, '2025-01-20 11:00', '2025-01-22 11:00', 'cancelled', 0),
(8, 6, '2025-02-10 08:00', '2025-02-12 08:00', 'completed', 2200),
(9, 9, '2025-02-15 09:00', '2025-02-18 09:00', 'confirmed', 19500),
(10, 10, '2025-02-20 10:00', '2025-02-23 10:00', 'pending', 24000);


-- Retrieve booking information along with Customer name and Vehicle name.
SELECT booking_id,  u.name as customer_name, v.name as vehicle_name, start_date, end_date, booking_status as status FROM bookings
JOIN users as u ON bookings.user_id = u.user_id JOIN vehicles as v ON bookings.vehicle_id = v.vehicle_id;


-- Find all vehicles that have never been booked.
SELECT v.* FROM vehicles v WHERE NOT EXISTS (
  SELECT 1 FROM bookings WHERE bookings.vehicle_id = v.vehicle_id
);


-- Retrieve all available vehicles of a specific type (e.g. cars).
SELECT * FROM vehicles WHERE type = 'car' AND available_status = 'available';


-- Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
SELECT 
  v.name as vehicle_name,
  COUNT(b.booking_id) AS total_bookings
FROM bookings b
JOIN vehicles v
  ON b.vehicle_id = v.vehicle_id
GROUP BY v.vehicle_id, v.name
HAVING COUNT(b.booking_id) > 2;