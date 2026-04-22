/*
 Vấn đề mở: Giám đốc muốn xem xét việc định giá các khóa học. Ông ấy cần một danh sách xuất ra 3 cột:
Tên khóa học (title)
Giá của khóa học đó (price)
Mức chênh lệch (Price_Difference): Cột này bằng Giá của khóa học đó TRỪ ĐI Giá trung bình của TOÀN BỘ các khóa học trên sàn. 
(Ví dụ: Khóa A giá 500k, TB sàn là 400k -> Độ lệch là +100k).
Giải pháp kiến trúc: Giải thích tác dụng của việc đặt một Scalar Subquery (Truy vấn lồng đơn trị) ngay bên trong mệnh đề SELECT. Tại sao nó giải quyết được bài toán vừa xem chi tiết, vừa xem tổng quan này?
-- giải pháp của em là:
Scalar Subquery trong SELECT nghĩa là trả về 1 giá trị duy nhất 
B1: tính trung bình dùng AVG(price)
B2: in mỗi dòng trong Courses 
	in title
    in price
    chệnh lệch = giá trị ban đầu - giá trung bình vừa tính bước 1
*/
-- đáp án
SELECT c.coure_name, c.price, c.price - (SELECT AVG(price) FROM Courses) AS Price_Difference 
FROM Courses c;
