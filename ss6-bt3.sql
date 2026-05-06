create database session6_bt3;

use session6_bt3;

-- Thiết kế I/O & Luồng: Trình bày ý tưởng logic. Làm sao để hàm SUM() hoặc COUNT() chỉ đếm những đơn có chữ 'CANCELLED' mà không đếm các đơn khác trong cùng một nhóm user_id?
-- để sum đếm được những đơn có chữ cancelled mà không đếm các đơn khác thì bên trong sum ta sử dụng câu lệnh điều kiện sao cho status = 'CANCELLED' thì sẽ trả về 1 ngược lại là 0 từ đó nếu là status = 'CANCELLED' thì sum sẽ cộng 1 còn ngược lại thì cộng 0 


SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;