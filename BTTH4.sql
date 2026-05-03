
CREATE DATABASE IF NOT EXISTS EDU_PRO;
USE EDU_PRO;

CREATE TABLE IF NOT EXISTS SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    HoTen VARCHAR(50),
    NgaySinh DATE
);

CREATE TABLE IF NOT EXISTS KhoaHoc (
    MaKH VARCHAR(10) PRIMARY KEY,
    TenKH VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS DangKy (
    MaSV VARCHAR(10),
    MaKH VARCHAR(10),
    Diem FLOAT,
    PRIMARY KEY (MaSV, MaKH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    FOREIGN KEY (MaKH) REFERENCES KhoaHoc(MaKH)
);

INSERT INTO SinhVien VALUES 
('SV001', 'Nguyen Van A', '2003-05-15'),
('SV002', 'Tran Thi B', '2005-02-10'),
('SV003', 'Le Van C', '2004-11-20'),
('SV004', 'Pham Minh D', '2006-01-01');

INSERT INTO KhoaHoc VALUES 
('KH01', 'Tiếng Anh Giao Tiếp'),
('KH02', 'Triết học'),
('KH03', 'Lập trình Python');

INSERT INTO DangKy VALUES 
('SV001', 'KH01', 8.5),
('SV002', 'KH01', 9.5),
('SV003', 'KH01', 9.5),
('SV001', 'KH02', 7.0),
('SV002', 'KH02', 6.5);


-- Yêu cầu 1: Sinh viên trẻ hơn SV001 (Ngày sinh lớn hơn)
SELECT * FROM SinhVien
WHERE NgaySinh > (SELECT NgaySinh FROM SinhVien WHERE MaSV = 'SV001');

-- Yêu cầu 2: Thủ khoa môn "Tiếng Anh Giao Tiếp"
SELECT sv.HoTen, sv.MaSV, dk.Diem
FROM SinhVien sv
JOIN DangKy dk ON sv.MaSV = dk.MaSV
JOIN KhoaHoc kh ON dk.MaKH = kh.MaKH
WHERE kh.TenKH = 'Tiếng Anh Giao Tiếp'
AND dk.Diem = (
    SELECT MAX(Diem) 
    FROM DangKy dk2 
    JOIN KhoaHoc kh2 ON dk2.MaKH = kh2.MaKH 
    WHERE kh2.TenKH = 'Tiếng Anh Giao Tiếp'
);

-- Yêu cầu 3: Sinh viên chưa đăng ký bất kỳ khóa học nào
SELECT * FROM SinhVien
WHERE MaSV NOT IN (SELECT DISTINCT MaSV FROM DangKy);

-- Yêu cầu 4: Xóa hoàn toàn khóa học "Triết học"
-- Lệnh 1: Xóa dữ liệu liên kết ở bảng "con" trước
DELETE FROM DangKy 
WHERE MaKH = (SELECT MaKH FROM KhoaHoc WHERE TenKH = 'Triết học');

-- Lệnh 2: Xóa dữ liệu ở bảng "cha"
DELETE FROM KhoaHoc WHERE TenKH = 'Triết học';

-- Kiểm tra lại kết quả sau khi xóa
SELECT * FROM KhoaHoc;
