USE library_project;

-- 1. Books not yet returned
select * from loans;
select * from members;
select * from books;
SELECT m.name, b.title, l.issue_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
ORDER BY l.issue_date;

-- 2. Most borrowed book
SELECT b.title, COUNT(*) AS times_borrowed
FROM loans l
JOIN books b ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC
LIMIT 1;

-- 3. Members who never borrowed a book
SELECT m.name
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
WHERE l.loan_id IS NULL;

-- 4. Overdue books and fines (14-day limit, Rs 2 per late day)
SELECT m.name, b.title,
  DATEDIFF(CURDATE(), l.issue_date) - 14 AS days_late,
  (DATEDIFF(CURDATE(), l.issue_date) - 14) * 2 AS fine
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
  AND DATEDIFF(CURDATE(), l.issue_date) > 14
ORDER BY days_late DESC;

-- 5. Available copies of each book
CREATE OR REPLACE VIEW book_availability AS
SELECT b.book_id, b.title, b.copies - COUNT(l.loan_id) AS available
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id AND l.return_date IS NULL
GROUP BY b.book_id, b.title, b.copies;

SELECT title, available FROM book_availability ORDER BY book_id;