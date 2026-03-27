SELECT users.name, rooms.room_type, bookings.check_in
FROM bookings
JOIN users ON bookings.user_id = users.id
JOIN rooms ON bookings.room_id = rooms.room_id;