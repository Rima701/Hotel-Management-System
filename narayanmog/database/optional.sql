-- Users
INSERT INTO users (name, email, password)
VALUES ('Rima', 'rima@gmail.com', '1234');

-- Rooms
INSERT INTO rooms (room_type, price, status)
VALUES 
('Single Room', 2000, 'Available'),
('Double Room', 3500, 'Available'),
('Deluxe Room', 5000, 'Available');

-- Booking
INSERT INTO bookings (user_id, room_id, check_in, check_out)
VALUES (1, 1, '2026-03-20', '2026-03-22');

-- Payment
INSERT INTO payments (booking_id, amount, status)
VALUES (1, 4000, 'Paid');