-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QLKhoThuoc;
GO

USE QLKhoThuoc;
GO

-- 2. Tạo các bảng danh mục (Bảng Cha - Không có khóa ngoại)

CREATE TABLE LoaiThuoc (
    _maLoaiThuoc VARCHAR(50) PRIMARY KEY,
    _tenLoaiThuoc NVARCHAR(255) NOT NULL
);
GO

CREATE TABLE NhaCungCap (
    _maNhaCungCap VARCHAR(50) PRIMARY KEY,
    _tenNhaCungCap NVARCHAR(255) NOT NULL
);
GO

CREATE TABLE KhachHang (
    _maKhachHang VARCHAR(50) PRIMARY KEY,
    _hoTen NVARCHAR(255) NOT NULL,
    _dienThoai VARCHAR(20) NOT NULL,
    _diaChi NVARCHAR(500) NOT NULL
);
GO

CREATE TABLE NhanVien (
    _maNhanVien VARCHAR(50) PRIMARY KEY,
    _hoTen NVARCHAR(255) NOT NULL,
    _dienThoai VARCHAR(20) NOT NULL,
    _diaChi NVARCHAR(500) NOT NULL,
    _tenDangNhap VARCHAR(50) NOT NULL,
    _matKhau VARCHAR(255) NOT NULL,
    _quyenHan BIT NOT NULL -- Kiểu bool trong C# tương ứng với BIT trong SQL
);
GO

-- 3. Tạo các bảng nghiệp vụ (Bảng Con - Có chứa khóa ngoại)

CREATE TABLE Thuoc (
    _maThuoc VARCHAR(50) PRIMARY KEY,
    _nhaCungCapMa VARCHAR(50) NOT NULL,
    _loaiThuocMa VARCHAR(50) NOT NULL,
    _tenThuoc NVARCHAR(255) NOT NULL,
    _donVi NVARCHAR(50) NOT NULL,
    _soLuong INT NOT NULL,
    _hinhAnh NVARCHAR(MAX), -- Dấu ? trong string? nghĩa là có thể NULL
    _moTa NVARCHAR(MAX),
    FOREIGN KEY (_nhaCungCapMa) REFERENCES NhaCungCap(_maNhaCungCap),
    FOREIGN KEY (_loaiThuocMa) REFERENCES LoaiThuoc(_maLoaiThuoc)
);
GO

CREATE TABLE HoaDon (
    _maHoaDon VARCHAR(50) PRIMARY KEY,
    _nhanVienMa VARCHAR(50) NOT NULL,
    _khachHangMa VARCHAR(50) NOT NULL,
    _ngayLap DATETIME NOT NULL,
    _ghiChuHoaDon NVARCHAR(MAX) NOT NULL,
    FOREIGN KEY (_nhanVienMa) REFERENCES NhanVien(_maNhanVien),
    FOREIGN KEY (_khachHangMa) REFERENCES KhachHang(_maKhachHang)
);
GO

CREATE TABLE HoaDonChiTiet (
    _maHoaDonChiTiet VARCHAR(50) PRIMARY KEY,
    _hoaDonMa VARCHAR(50) NOT NULL,
    _thuocMa VARCHAR(50) NOT NULL,
    _soLuongLayRa SMALLINT NOT NULL, -- Kiểu short trong C# tương ứng với SMALLINT
    _donVi NVARCHAR(50) NOT NULL,
    FOREIGN KEY (_hoaDonMa) REFERENCES HoaDon(_maHoaDon),
    FOREIGN KEY (_thuocMa) REFERENCES Thuoc(_maThuoc)
);
GO