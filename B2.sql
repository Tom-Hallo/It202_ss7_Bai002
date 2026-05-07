SELECT SUM(total_spent) 
FROM (
	SELECT student_id, SUM(amount) AS total_spent 
	FROM Payments
	GROUP BY student_id
	HAVING SUM(amount) > 10000000
) AS total_income;

-- Derived Table là một bảng dữ liệu tạm thời được tạo ra ngay trong lúc thực thi câu lệnh SQL bằng cách đặt một truy vấn con (Subquery) vào mệnh đề FROM
-- Nếu cần tạo bảng mới tạm thời thành cần phải có alias