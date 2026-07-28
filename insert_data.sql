USE BookManagement;

-- ===========================================
-- Books
-- ===========================================

INSERT INTO Books
(title,author,category,price,published_year,available_copies)
VALUES
('Clean Code','Robert C. Martin','Programming',799.00,2008,5),
('Atomic Habits','James Clear','Self Help',599.00,2018,6),
('The Alchemist','Paulo Coelho','Fiction',399.00,1988,7),
('Harry Potter','J.K. Rowling','Fantasy',699.00,1997,3),
('Deep Work','Cal Newport','Productivity',499.00,2016,4),
('Think and Grow Rich','Napoleon Hill','Finance',450.00,1937,8),
('Rich Dad Poor Dad','Robert Kiyosaki','Finance',550.00,1997,6),
('The Pragmatic Programmer','Andrew Hunt','Programming',899.00,1999,5),
('Ikigai','Hector Garcia','Self Help',350.00,2016,7),
('Python Crash Course','Eric Matthes','Programming',950.00,2023,5);

-- ===========================================
-- Members
-- ===========================================

INSERT INTO Members
(member_name,email,phone,join_date)
VALUES
('Rahul','rahul@gmail.com','9876543210','2025-01-10'),
('Priya','priya@gmail.com','9876543211','2025-02-15'),
('Arjun','arjun@gmail.com','9876543212','2025-03-20'),
('Sneha','sneha@gmail.com','9876543213','2025-04-12'),
('Vikram','vikram@gmail.com','9876543214','2025-05-15');

-- ===========================================
-- Borrowed Books
-- ===========================================

INSERT INTO BorrowedBooks
(member_id,book_id,borrow_date,return_date,status)
VALUES
(1,2,'2025-07-01','2025-07-08','Returned'),
(2,1,'2025-07-05',NULL,'Borrowed'),
(3,5,'2025-07-10',NULL,'Borrowed'),
(4,4,'2025-07-12','2025-07-18','Returned'),
(5,8,'2025-07-15',NULL,'Borrowed'),
(1,7,'2025-07-20',NULL,'Borrowed');