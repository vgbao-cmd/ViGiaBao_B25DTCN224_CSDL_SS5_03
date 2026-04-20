/* Input 
order_id 
restaurant_location 
min_trust_score 
 
 Output 
Danh sách tài xế thỏa điều kiện:
status = 'AVAILABLE'
trust_score >= min_trust_score
Đã được sắp xếp ưu tiên đúng thứ tự */

/*
Logic kiểm tra min_trust_score trước khi gọi SQL
Nhận giá trị min_trust_score từ cấu hình hệ thống
Kiểm tra giá trị:
Nếu min_trust_score < 0
Gán lại min_trust_score = 0
Ghi log cảnh báo: "Config trust_score không hợp lệ (âm)"
Ngược lại nếu min_trust_score > 100
Gán lại min_trust_score = 100
Ngược lại
Giữ nguyên giá trị
Sau khi xử lý xong:
Sử dụng min_trust_score đã hợp lệ để truyền vào câu SQL
*/
SELECT *
FROM Drivers 
WHERE status_driver = 'AVAILABLE'
AND trust_score > 80
ORDER BY distance_km ASC
LIMIT 1;