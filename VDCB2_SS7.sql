SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;
/*Derived Table (bảng dẫn xuất) là một bảng tạm thời được tạo ra từ kết quả của một câu lệnh SELECT 
con đặt trong mệnh đề FROM. SQL xem bảng này như một bảng thật để tiếp tục truy vấn dữ liệu bên ngoài
. Vì nó hoạt động giống một bảng độc lập nên chuẩn SQL bắt buộc phải đặt bí danh (alias) cho Derived 
Table để hệ quản trị cơ sở dữ liệu có thể nhận diện và tham chiếu đến nó trong quá trình xử lý truy 
vấn. Nếu không có alias, MySQL sẽ không biết gọi bảng tạm đó là gì, dẫn đến lỗi "Every derived table 
must have its own alias".