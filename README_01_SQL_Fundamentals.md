# Module 01: SQL Fundamentals
**Mini project:** Student Management System
**Script:** `01_sql_fundamentals_student_management.sql`
**Database created:** `m1_student_db`

## What this project does
Stores departments, students and their marks, then shows every basic SQL command on that data.

## Tables
| Table | Purpose |
|---|---|
| departments | Department names (PRIMARY KEY, UNIQUE) |
| students | Student details (FOREIGN KEY to departments, CHECK age >= 16, DEFAULT city) |
| marks | Subject scores (FOREIGN KEY to students, CHECK score 0 to 100) |

## Topics covered, in script order
1. Database, tables, rows, columns: `CREATE DATABASE`, `CREATE TABLE`
2. DDL: `CREATE`, `ALTER` (add, modify, drop column), `TRUNCATE`, `DROP`
3. DML: `INSERT`, `UPDATE`, `DELETE`
4. DQL: `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`
5. Aggregate functions: `SUM`, `COUNT`, `AVG`, `MIN`, `MAX`
6. Joins: `INNER`, `LEFT`, `RIGHT`, `FULL` (done with `UNION`)
7. Subqueries and constraints
8. DCL: `GRANT`, `REVOKE`
9. TCL: `COMMIT`, `ROLLBACK`, `SAVEPOINT`

## How to run
1. File > Open SQL Script > choose the file.
2. Click the first lightning bolt icon (or Ctrl+Shift+Enter).
3. Refresh the Schemas panel and open `m1_student_db`.

## What you should see
- `students` shows 6 rows (the temporary user is inserted and deleted).
- The `LEFT JOIN` shows Meena with an empty department. The `RIGHT JOIN` shows Mechanical with no student.
- The savepoint demo shows mark 2 going to 0, then returning to its original value after `ROLLBACK TO SAVEPOINT`.

## Notes for the video
- MySQL has no `FULL JOIN` keyword, so the script combines `LEFT JOIN` and `RIGHT JOIN` with `UNION`.
- One `INSERT` that would break the CHECK rule is commented out. Uncomment it to show the error.
- Run the DCL part as the root user.
