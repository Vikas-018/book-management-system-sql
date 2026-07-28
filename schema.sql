-- ===========================================
-- Book Management System
-- Schema Creation
-- ===========================================

DROP DATABASE IF EXISTS BookManagement;

CREATE DATABASE BookManagement;

USE BookManagement;

-- ==========================
-- Books Table
-- ==========================

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(8,2) CHECK(price > 0),
    published_year INT,
    available_copies INT DEFAULT 0 CHECK(available_copies >= 0)
);

-- ==========================
-- Members Table
-- ==========================

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE
);

-- ==========================
-- Borrowed Books Table
-- ==========================

CREATE TABLE BorrowedBooks (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20),

    CONSTRAINT fk_member
        FOREIGN KEY(member_id)
        REFERENCES Members(member_id),

    CONSTRAINT fk_book
        FOREIGN KEY(book_id)
        REFERENCES Books(book_id)
);