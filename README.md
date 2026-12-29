# Library Management System

A small MySQL project that tracks books, members and loans.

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

## How to run
Run these files in MySQL Workbench in order:

1. `schema.sql`
2. `data.sql`
3. `queries.sql`

The fine query uses `CURDATE()`, so results change depending on the day it is run.

## Concepts used
Primary and foreign keys, constraints, joins, GROUP BY, date functions and views.
