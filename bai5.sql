-- lấy danh sách phòng từ bảng Rooms
-- nối với bảng Bookings theo room_id
-- những phòng nào không có trong Bookings sẽ bị NULL
-- lọc những dòng có booking bị NULL
-- lấy ra room_id và room_name

-- Không dùng NOT IN nữa vì dễ dính NULL
-- Dùng LEFT JOIN:
-- nối Rooms với Bookings
-- phòng nào không có ai đặt → bên Bookings sẽ là NULL
-- chỉ cần lấy mấy dòng NULL đó là xong


SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;