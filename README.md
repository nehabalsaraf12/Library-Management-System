# Library Management System

A small MySQL project that tracks books, members and loans.

## Tables
- **books**: title, author, category and number of copies
- **members**: name and phone number
- **loans**: which member borrowed which book, with issue and return dates
  
## Features
- Lists books not yet returned
- Finds the most borrowed book and members who never borrowed
- Calculates overdue fines (14-day limit, ₹2 per late day)
- Shows available copies using a view

## ER Diagram
```
+------------------+              +------------------+
|      BOOKS       |              |     MEMBERS      |
+------------------+              +------------------+
| book_id (PK)     |              | member_id (PK)   |
| title            |              | name             |
| author           |              | phone            |
| category         |              +------------------+
| copies           |                       |
+------------------+                       | 1
         |                                 |
         | 1                               |
         |       +------------------+      |
         |       |      LOANS       |      |
         |     M +------------------+ M    |
         +-------| loan_id (PK)     |------+
                 | book_id (FK)     |
                 | member_id (FK)   |
                 | issue_date       |
                 | return_date      |
                 +------------------+
```

## How to Run
Run these files in MySQL Workbench, in this order:
1. `Schema.sql` (creates the database and tables)
2. `Data.sql` (adds sample data)
3. `Queries.sql` (runs the queries)

## Concepts used
Primary and foreign keys, constraints, joins, GROUP BY, date functions and views.
