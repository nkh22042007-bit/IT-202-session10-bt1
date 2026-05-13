-- [BÀI TẬP] BẢO MẬT THÔNG TIN BỆNH NHÂN QUA TẦNG VIEW

-- 1. KHỞI TẠO CẤU TRÚC VÀ DỮ LIỆU GỐC
-- Tạo bảng Patients với các trường thông tin nhạy cảm
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

-- Chèn dữ liệu mẫu
INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES 
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

-- 2. TẠO VIEW BẢO MẬT (Requirement 1 & 2)
-- Tạo View 'Reception_Patient_View' chỉ chứa các cột cơ bản
-- Sử dụng WITH CHECK OPTION để chặn cập nhật tuổi < 0
CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID, 
    Full_Name, 
    Age, 
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

-- 3. KIỂM THỬ DỮ LIỆU (Requirement 3)

-- a. Kiểm tra truy vấn SELECT qua View
-- Xác nhận các cột nhạy cảm (HIV_Status, Mental_Health_History) đã bị ẩn
SELECT * FROM Reception_Patient_View;

-- b. Kiểm tra cơ chế bảo vệ của View (Cập nhật tuổi hợp lệ > 0)
-- Thao tác này sẽ THÀNH CÔNG
UPDATE Reception_Patient_View 
SET Age = 35 
WHERE Patient_ID = 1;

-- c. Kiểm tra cơ chế bảo vệ của View (Cập nhật tuổi KHÔNG hợp lệ < 0)
-- Thao tác này sẽ THẤT BẠI do ràng buộc WITH CHECK OPTION
-- UPDATE Reception_Patient_View SET Age = -5 WHERE Patient_ID = 1;