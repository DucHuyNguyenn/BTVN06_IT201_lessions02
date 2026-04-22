-- Tạo database
CREATE DATABASE library_management;
USE library_management;

-- 1. Tạo bảng BOOK
CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY,
    
    TenSach VARCHAR(200) NOT NULL,
    
    SoLuong INT NOT NULL 
        CHECK (SoLuong >= 0),
    
    GiaThue DECIMAL(10,2) DEFAULT 5000
);

-- 2. Thêm cột NgayNhap
ALTER TABLE BOOK
ADD NgayNhap DATE;

-- 3. Tạo bảng BORROW_BOOKS
CREATE TABLE BORROW_BOOKS (
    MaMuon INT AUTO_INCREMENT PRIMARY KEY,
    
    MaSach CHAR(5) NOT NULL,
    
    NgayMuon DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_borrow_book
    FOREIGN KEY (MaSach)
    REFERENCES BOOK(MaSach)
   
);