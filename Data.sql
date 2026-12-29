-- Sample data (names and phone numbers are made up)
USE library_project;

INSERT INTO books (book_id, title, author, category, copies) VALUES
(1,'Wings of Fire','A.P.J. Abdul Kalam','Biography',4),
(2,'The Guide','R.K. Narayan','Fiction',3),
(3,'Godan','Premchand','Fiction',2),
(4,'The Discovery of India','Jawaharlal Nehru','History',2),
(5,'Database System Concepts','Abraham Silberschatz','Education',5),
(6,'Let Us C','Yashavant Kanetkar','Education',4),
(7,'A Brief History of Time','Stephen Hawking','Science',2),
(8,'Malgudi Days','R.K. Narayan','Fiction',3);

INSERT INTO members (member_id, name, phone) VALUES
(1,'Aarav Sharma','9000000001'),
(2,'Priya Patil','9000000002'),
(3,'Rohan Deshmukh','9000000003'),
(4,'Sneha Joshi','9000000004'),
(5,'Imran Shaikh','9000000005'),
(6,'Neha Kulkarni','9000000006');

INSERT INTO loans (loan_id, book_id, member_id, issue_date, return_date) VALUES
(1,5,1,'2026-11-02','2026-11-12'),
(2,1,2,'2026-11-05','2026-11-15'),
(3,5,3,'2026-11-10','2026-11-28'),
(4,2,1,'2026-11-18','2026-11-25'),
(5,6,4,'2026-11-20',NULL),
(6,5,2,'2026-12-01','2026-12-10'),
(7,1,5,'2026-12-05',NULL),
(8,3,3,'2026-12-08','2026-12-18'),
(9,7,1,'2026-12-15',NULL),
(10,5,4,'2026-12-20',NULL);