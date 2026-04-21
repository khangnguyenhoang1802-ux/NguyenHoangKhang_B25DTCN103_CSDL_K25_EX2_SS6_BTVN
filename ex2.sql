CREATE TABLE BTVN_SS6;
USE BTVN_SS6;

/*
Bản chất của phép toán GROUP BY là sự nén dữ liệu. Khi bạn dùng GROUP BY hotel_id, hệ thống sẽ gom tất cả các dòng dữ liệu (các phòng) thuộc cùng một khách sạn lại thành một dòng duy nhất trên kết quả trả về.
Việc cố tình nhét cột room_name vào lệnh SELECT gây ra sự phá vỡ tính logic mạch lạc vì:
Hàm MIN(price_per_night) đưa ra một chỉ thị toán học rõ ràng: "Trong n dòng bị nén lại đó, hãy chọn ra con số nhỏ nhất". Hệ thống hiểu và làm được.
Tuy nhiên, với cột room_name, hệ thống bị bối rối. Một khách sạn có rất nhiều phòng (Phòng Đơn, Phòng Đôi, Phòng Tổng thống...). Khi nén chúng lại thành 1 dòng, hệ thống không biết phải chọn tên phòng nào để hiển thị lên vì không có hàm gộp (như MIN, MAX, SUM) nào đi kèm để chỉ định cách lấy dữ liệu.
Trên các bản MySQL cũ, hệ thống có thể "nhắm mắt làm ngơ" và chọn bừa một tên phòng đầu tiên nó đọc được, dẫn đến dữ liệu trả ra sai lệch (Giá rẻ nhất có thể là của Phòng Đơn, nhưng tên phòng hiển thị lại là Phòng Tổng thống). Chế độ Strict Mode (ONLY_FULL_GROUP_BY) sinh ra để ngăn chặn sự mập mờ này: Mọi cột nằm trong SELECT phải nằm trong GROUP BY, hoặc phải được bọc trong một hàm gộp.
*/

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;