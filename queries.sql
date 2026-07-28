USE BookManagement;

-- ==================================================
-- 1. Display all books
-- ==================================================

SELECT * FROM Books;

-- ==================================================
-- 2. Display all members
-- ==================================================

SELECT * FROM Members;

-- ==================================================
-- 3. Display all borrow records
-- ==================================================

SELECT * FROM BorrowedBooks;

-- ==================================================
-- 4. Books costing more than ₹500
-- ==================================================

SELECT *
FROM Books
WHERE price > 500;

-- ==================================================
-- 5. Programming books
-- ==================================================

SELECT *
FROM Books
WHERE category='Programming';

-- ==================================================
-- 6. Books published after 2010
-- ==================================================

SELECT *
FROM Books
WHERE published_year > 2010;

-- ==================================================
-- 7. Books ordered by price
-- ==================================================

SELECT *
FROM Books
ORDER BY price DESC;

-- ==================================================
-- 8. Count total books
-- ==================================================

SELECT COUNT(*) AS total_books
FROM Books;

-- ==================================================
-- 9. Average price
-- ==================================================

SELECT AVG(price) AS average_price
FROM Books;

-- ==================================================
-- 10. Maximum price
-- ==================================================

SELECT MAX(price) AS highest_price
FROM Books;

-- ==================================================
-- 11. Minimum price
-- ==================================================

SELECT MIN(price) AS lowest_price
FROM Books;

-- ==================================================
-- 12. Books available
-- ==================================================

SELECT *
FROM Books
WHERE available_copies>0;

-- ==================================================
-- 13. Count books by category
-- ==================================================

SELECT
category,
COUNT(*) total_books
FROM Books
GROUP BY category;

-- ==================================================
-- 14. Categories having more than one book
-- ==================================================

SELECT
category,
COUNT(*) total_books
FROM Books
GROUP BY category
HAVING COUNT(*)>1;

-- ==================================================
-- 15. Borrow details with member and book
-- ==================================================

SELECT
bb.borrow_id,
m.member_name,
b.title,
bb.borrow_date,
bb.return_date,
bb.status
FROM BorrowedBooks bb
JOIN Members m
ON bb.member_id=m.member_id
JOIN Books b
ON bb.book_id=b.book_id;

-- ==================================================
-- 16. Currently borrowed books
-- ==================================================

SELECT
m.member_name,
b.title
FROM BorrowedBooks bb
JOIN Members m
ON bb.member_id=m.member_id
JOIN Books b
ON bb.book_id=b.book_id
WHERE bb.status='Borrowed';

-- ==================================================
-- 17. Number of books borrowed by each member
-- ==================================================

SELECT
m.member_name,
COUNT(bb.borrow_id) books_borrowed
FROM Members m
LEFT JOIN BorrowedBooks bb
ON m.member_id=bb.member_id
GROUP BY m.member_name;

-- ==================================================
-- 18. Members who borrowed more than one book
-- ==================================================

SELECT
member_id,
COUNT(*) total_books
FROM BorrowedBooks
GROUP BY member_id
HAVING COUNT(*)>1;

-- ==================================================
-- 19. Most expensive book
-- ==================================================

SELECT *
FROM Books
ORDER BY price DESC
LIMIT 1;

-- ==================================================
-- 20. Cheapest book
-- ==================================================

SELECT *
FROM Books
ORDER BY price
LIMIT 1;

-- ==================================================
-- 21. Books never borrowed
-- ==================================================

SELECT *
FROM Books
WHERE book_id NOT IN
(
SELECT book_id
FROM BorrowedBooks
);

-- ==================================================
-- 22. Members who never borrowed
-- ==================================================

SELECT *
FROM Members
WHERE member_id NOT IN
(
SELECT member_id
FROM BorrowedBooks
);

-- ==================================================
-- 23. Total borrowed books
-- ==================================================

SELECT COUNT(*) AS borrowed_books
FROM BorrowedBooks
WHERE status='Borrowed';

-- ==================================================
-- 24. Total returned books
-- ==================================================

SELECT COUNT(*) AS returned_books
FROM BorrowedBooks
WHERE status='Returned';

-- ==================================================
-- 25. Finance books
-- ==================================================

SELECT *
FROM Books
WHERE category='Finance';