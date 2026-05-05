-- Thiết kế luồng dữ liệu 
SELECT *
FROM Departments d
JOIN Invoices i 
    ON d.Dept_ID = i.Dept_ID
JOIN Patients p 
    ON i.Patient_ID = p.Patient_ID;

-- Tạo View báo cáo
CREATE OR REPLACE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i 
    ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- Kiểm thử
SELECT * FROM Department_Revenue_View;

-- Giả lập kế toán sửa (SẼ BỊ LỖI)
UPDATE Department_Revenue_View
SET Total_Revenue = 9999
WHERE Dept_Name = 'Nội';