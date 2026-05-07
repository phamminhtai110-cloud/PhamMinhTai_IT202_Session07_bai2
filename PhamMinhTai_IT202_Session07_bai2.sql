-- =========================================
-- BÁO CÁO "BIẾN MẤT" CỦA PHÒNG ĐÀO TẠO
-- FIX ERROR: Every derived table must have its own alias
-- =========================================

/*
1. GIẢI THÍCH KIẾN TRÚC DỮ LIỆU
------------------------------------------------

Derived Table (Bảng dẫn xuất) là:
- Một bảng tạm được tạo ra từ câu lệnh SELECT con
- Thường xuất hiện trong mệnh đề FROM

Ví dụ:

FROM (
    SELECT ...
) 

Kết quả của SELECT bên trong sẽ được MySQL xem như
một bảng tạm thời để truy vấn tiếp.

------------------------------------------------
VÌ SAO PHẢI CÓ ALIAS?
------------------------------------------------

SQL cần đặt tên cho bảng tạm đó để:

1. Tham chiếu dữ liệu
2. Phân biệt với các bảng khác
3. Quản lý execution plan
4. Tuân thủ chuẩn SQL

Nếu không có alias:
- MySQL không biết gọi bảng tạm đó là gì
- Không thể quản lý scope dữ liệu

=> Báo lỗi:

"Every derived table must have its own alias"
*/


-- =========================================
-- CÂU LỆNH SAI (THIẾU ALIAS)
-- =========================================

/*
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);
*/


-- =========================================
-- CÂU LỆNH ĐÚNG
-- =========================================

SELECT SUM(total_spent) AS vip_revenue
FROM (
    SELECT student_id,
           SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;


-- =========================================
-- GIẢI THÍCH LOGIC
-- =========================================
/*
Bước 1:
- Gom nhóm theo student_id
- Tính tổng tiền từng học viên

Bước 2:
- Chỉ giữ học viên có tổng chi tiêu > 10 triệu

Bước 3:
- Bảng tạm được đặt tên là:
  vip_students

Bước 4:
- SUM toàn bộ total_spent
=> Ra tổng doanh thu từ học viên VIP
*/