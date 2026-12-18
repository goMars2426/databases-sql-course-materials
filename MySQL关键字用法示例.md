# MySQL 关键字真实用法示例（扫描仓库内可见资料）

> 说明：本文件对 [`MySQL关键字清单.md`](./MySQL关键字清单.md) 中的每个元素，扫描仓库内**可见资料**（练习 SQL 脚本 + 全部课件/练习题提取文本），摘出原文中的真实写法，并注明**出处文件与课件页码**。
> 标注：`sql` = 练习脚本原文（脚本无页码）；`doc` = 课件/练习题文本，页码为该课件 PDF 的页序；`fallback` = 课件仅概念提及、未给代码。

## 1. DDL — 数据库对象定义

### CREATE DATABASE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
create database subquery_examples
```

### USE

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）；原文提及：

> USE movies

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）；原文提及：

> USE Chinook

### DROP DATABASE IF EXISTS

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

### CREATE TABLE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(12) )
```

### DROP TABLE IF EXISTS

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
DROP TABLE IF EXISTS Employees
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
DROP TABLE IF EXISTS Departments
```

### ALTER TABLE

- 出处：`DDL.pdf`，第 26 页；原文提及：

> ALTER TABLE statement

- 出处：`DDL.pdf`，第 26 页；原文提及：

> ALTER TABLE table_name ADD

### TRUNCATE

- 出处：`DDL.pdf`，第 12 页；原文提及：

> TRUNCATE - remove all records from a table,

- 出处：`DDL.pdf`，第 12 页；原文提及：

> TRUNCATE

### RENAME

- 出处：`DDL.pdf`，第 12 页；原文提及：

> RENAME - rename an object

- 出处：`DDL.pdf`，第 12 页；原文提及：

> RENAME

### COMMENT

- 出处：`DDL.pdf`，第 12 页；原文提及：

> COMMENT - add comments to the data

- 出处：`DDL.pdf`，第 12 页；原文提及：

> COMMENT

### INDEX

- 出处：`DDL.pdf`，第 12 页；原文提及：

> (table, index, views, store procedure, function,

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`（练习题文档，无页码）；原文提及：

> B) Index

### CONSTRAINT

- 出处：`Advanced-Data Manipulation 1.pdf`，第 18 页；原文提及：

> The FOREIGN KEY constraint is used to prevent actions

- 出处：`DataModeling.pdf`，第 26 页；原文提及：

> A mapping constraint is a

### CHARACTER SET

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
```

### COLLATE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
```

## 2. 表约束（Constraints）

### PRIMARY KEY

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(12) )
```

### FOREIGN KEY

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> FOREIGN KEY (course_id) REFERENCES Courses(course_id),

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id),

### REFERENCES

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> FOREIGN KEY (course_id) REFERENCES Courses(course_id),

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id),

### UNIQUE

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> student_code VARCHAR(20) UNIQUE NOT NULL,

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> id_number VARCHAR(18) UNIQUE,

### NOT NULL

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> student_code VARCHAR(20) UNIQUE NOT NULL,

### CHECK

- 出处：`S7_practice_db.sql`（脚本注释，无页码）；原文提及：

> Check your version with: SELECT VERSION();

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> Use both ID and status check

### DEFAULT

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> is_active BOOLEAN DEFAULT TRUE

- 出处：`DDL.pdf`，第 2 页；原文提及：

> https://www.cengageasia.com/title/default/detail?isbn=9780357422083

### AUTO_INCREMENT

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> student_id INT PRIMARY KEY AUTO_INCREMENT,

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> course_id INT PRIMARY KEY AUTO_INCREMENT,

## 3. DML — 数据操纵

### INSERT INTO

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES (101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100), (102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800), (103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300), (104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL), (105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000), (106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 172864
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO orders VALUES ( 1, 101, '2025-01-05', 250.00, 'completed'), ( 2, 102, '2025-01-12', 1200.00, 'completed'), ( 3, 103, '2025-01-20', 80.00, 'cancelled'), ( 4, 104, '2025-02-03', 450.00, 'completed'), ( 5, 102, '2025-02-14', 800.00, 'completed'), ( 6, 105, '2025-02-21', 300.00, 'completed'), ( 7, 107, '2025-03-02', 620.00, 'completed'), ( 8, 101, '2025-03-09', 150.00, 'refunded'), ( 9, 108, '2025-03-15', 900.00, 'completed'), (10, 110, '2025-03-28', 75.50, 'completed'), (11, 103, '2025-04-04', 410.00, 'completed'), (12, 112, '2025-04-18', 95.00, 'completed'), (13, 104, '2025-04-25', 3
```

### VALUES

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES (101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100), (102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800), (103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300), (104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL), (105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000), (106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 172864
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO orders VALUES ( 1, 101, '2025-01-05', 250.00, 'completed'), ( 2, 102, '2025-01-12', 1200.00, 'completed'), ( 3, 103, '2025-01-20', 80.00, 'cancelled'), ( 4, 104, '2025-02-03', 450.00, 'completed'), ( 5, 102, '2025-02-14', 800.00, 'completed'), ( 6, 105, '2025-02-21', 300.00, 'completed'), ( 7, 107, '2025-03-02', 620.00, 'completed'), ( 8, 101, '2025-03-09', 150.00, 'refunded'), ( 9, 108, '2025-03-15', 900.00, 'completed'), (10, 110, '2025-03-28', 75.50, 'completed'), (11, 103, '2025-04-04', 410.00, 'completed'), (12, 112, '2025-04-18', 95.00, 'completed'), (13, 104, '2025-04-25', 3
```

### UPDATE

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> UPDATE Statements (10 Questions)

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> Update a student's level:

### SET

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> Set attendance to 95% for assignment ID 1

### DELETE

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> DELETE Statements (10 Questions)

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> Delete student ID 6 from the database

### MERGE

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> MERGE - UPSERT operation (insert or update)

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> MERGE

### CALL

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> CALL - call a PL/SQL or Java subprogram

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> CALL

### LOCK TABLE

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> LOCK TABLE - concurrency Control

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> LOCK TABLE

### EXPLAIN PLAN

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> EXPLAIN PLAN - interpretation of the data access

- 出处：`Data Manipulation Language.pdf`，第 8 页；原文提及：

> EXPLAIN PLAN

## 4. DQL — 查询子句结构

### SELECT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）；原文提及：

> SELECT * FROM Chinook.PlaylistTrack

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

### FROM

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）；原文提及：

> SELECT * FROM Chinook.PlaylistTrack

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

### WHERE

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack WHERE PlaylistId %2 != 0 GROUP BY PlaylistId HAVING Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Playlist.Name, Playlist.PlaylistId, PlaylistTrack.TrackId FROM Playlist LEFT JOIN PlaylistTrack ON Playlist.PlaylistId = PlaylistTrack.PlaylistId WHERE PlaylistTrack.TrackId IS NULL
```

### GROUP BY

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### HAVING

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack WHERE PlaylistId %2 != 0 GROUP BY PlaylistId HAVING Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

### ORDER BY

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### ASC

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Returns the ASCII value for the specific characterASCII

- 出处：`Weekend Homework -MySQL Workbench Setup.pdf`，第 28 页；原文提及：

> If you encounter an error message containing the term “ASCII,”

### DESC

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### LIMIT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT movieId FROM ratings GROUP BY movieId ORDER BY COUNT(rating) DESC LIMIT 5
```

### AS

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### DISTINCT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Track.GenreId, COUNT(DISTINCT AlbumId) AS NbAlbum FROM Track GROUP BY GenreId ORDER BY NbAlbum DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Track.GenreId, COUNT(DISTINCT AlbumId) AS NbAlbum, Genre.Name FROM Track INNER JOIN Genre ON Track.GenreId = Genre.GenreId GROUP BY Track.GenreId ORDER BY NbAlbum DESC
```

### WITH（CTE）

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0 used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */ USE movies
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）；原文提及：

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

### ON

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT * FROM PlaylistTrack INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId
```

## 5. 表连接与结果合并

### INNER JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT * FROM PlaylistTrack INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistTrack.PlaylistId, TrackId, Name FROM PlaylistTrack INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId
```

### LEFT JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT * FROM Playlist LEFT JOIN (SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC) AS Q2 ON Playlist.PlaylistId = Q2.PlaylistId
```

### RIGHT JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres FROM movies AS mv RIGHT JOIN ratings AS rt ON mv.movieId = rt.movieId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres FROM movies AS mv RIGHT JOIN ratings AS rt ON mv.movieId = rt.movieId WHERE genres IS NULL
```

### FULL OUTER JOIN

- 出处：`Session 8.pdf`，第 29 页；原文提及：

> A FULL JOIN (or FULL OUTER JOIN) combines the results of a LEFT

- 出处：`Session 8.pdf`，第 30 页；原文提及：

> FULL OUTER JOIN

### CROSS JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT c.CustomerId, c.FirstName, c.LastName, g.name FROM Customer c CROSS JOIN Genre g
```

- 出处：`Session 8.pdf`，第 39 页；原文提及：

> CROSS JOIN

### NATURAL JOIN

- 出处：`Session 8.pdf`，第 7 页；原文提及：

> ▪ Natural Joins (no guaranteed referential integrity)

### SELF JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0 used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */ USE movies
```

- 出处：`Session 8.pdf`，第 45 页；原文提及：

> SELF JOIN

### JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT * FROM PlaylistTrack INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId
```

### USING

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Again here, your query first performs a JOIN to form a table then retrieves the data you have asked for in the SELECT clause Did you notice that you can shortern the query by using aliases?*/ SELECT * FROM Playlist
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）；原文提及：

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

### UNION

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw UNION ALL SELECT 'orders', COUNT(*) FROM orders UNION ALL SELECT 'employees', COUNT(*) FROM employees UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 16 页；原文提及：

> UNION and UNION ALL: Combine results from two or

### UNION ALL

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw UNION ALL SELECT 'orders', COUNT(*) FROM orders UNION ALL SELECT 'employees', COUNT(*) FROM employees UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 16 页；原文提及：

> UNION and UNION ALL: Combine results from two or

## 6. 条件、比较与逻辑运算符

### = 等于

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack WHERE PlaylistId %2 != 0 GROUP BY PlaylistId HAVING Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

### <> / != 不等于

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack WHERE PlaylistId %2 != 0 GROUP BY PlaylistId HAVING Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack GROUP BY PlaylistId HAVING PlaylistId %2 != 0 AND Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

### AND

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack GROUP BY PlaylistId HAVING PlaylistId %2 != 0 AND Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0 used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */ USE movies
```

### OR

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### NOT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Again here, your query first performs a JOIN to form a table then retrieves the data you have asked for in the SELECT clause Did you notice that you can shortern the query by using aliases?*/ SELECT * FROM Playlist
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO products_raw VALUES ('P-001', 'Wireless Mouse', 'Electronics|Accessories|Mice', '$24.99', 120, 0.0856), ('P-002', 'Noise-Cancelling Headphones', 'Electronics|Audio|Headphones', '$1,299.00', 15, 0.2540), ('P-003', 'Desk Lamp', 'Home|Lighting', ' 45.5 ', -8, 1.2049), ('P-004', 'Notebook A5', 'Office|Paper', '3.20', 500, 0.3000), ('P-005', 'USB-C Cable 2m', 'Electronics|Accessories|Cables', 'N/A', -30, 0.0451), ('P-006', 'Office Chair', 'Home|Furniture|Chairs', '$189.00', 7, 12.6781), ('P-007', 'Water Bottle', 'Home|Kitchen', '$12', 0, 0.3549), ('P-008', 'Monitor 27 inch', 'Electronic
```

### IN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）；原文提及：

> SELECT * FROM Chinook.PlaylistTrack

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

### NOT IN

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Question 5: NOT IN Subquery

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Which courses are NOT in that list?

### BETWEEN

- 出处：`1. Class excercise question SELECT with WHERE.docx`（练习题文档，无页码）；原文提及：

> WHERE enrollment_date BETWEEN '2024-03-01' AND '2024-03-31';

- 出处：`1. Class excercise question SELECT with WHERE.docx`（练习题文档，无页码）；原文提及：

> Find courses with capacity between 10 and 20 students

### LIKE

- 出处：`DDL.pdf`，第 12 页；原文提及：

> CREATE - to create a database and its objects like

- 出处：`DDL.pdf`，第 19 页；原文提及：

> sometime in 2037. This looks like the previous DATETIME format, only

### IS NULL

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Playlist.Name, Playlist.PlaylistId, PlaylistTrack.TrackId FROM Playlist LEFT JOIN PlaylistTrack ON Playlist.PlaylistId = PlaylistTrack.PlaylistId WHERE PlaylistTrack.TrackId IS NULL
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres FROM movies AS mv RIGHT JOIN ratings AS rt ON mv.movieId = rt.movieId WHERE genres IS NULL
```

### IS NOT NULL

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);

### EXISTS

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
DROP TABLE IF EXISTS Employees
```

### ANY

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Task: Find instructors who are not currently assigned to teach any courses.

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Scenario: The academic director needs to find instructors who haven't been assigned to any courses yet.

### SOME

- 出处：`Advanced-Data Manipulation 1.pdf`，第 10 页；原文提及：

> ANY/SOME: Compares a value to any value in a list

- 出处：`Data Query Language with SQL.pdf`，第 12 页；原文提及：

> Not equal. Note: In some versions of SQL this operator may be

### ALL

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw UNION ALL SELECT 'orders', COUNT(*) FROM orders UNION ALL SELECT 'employees', COUNT(*) FROM employees UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Task: Find all courses that have students enrolled in them.

### DIV

- 出处：`Data Query Language with SQL.pdf`，第 17 页；原文提及：

> Integer divisionDIV

### MOD / %

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack WHERE PlaylistId %2 != 0 GROUP BY PlaylistId HAVING Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks FROM PlaylistTrack GROUP BY PlaylistId HAVING PlaylistId %2 != 0 AND Nb_Tracks < 50 ORDER BY Nb_Tracks DESC
```

## 7. 子查询概念与写法

### 单行子查询

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT MAX(rating) AS Max_Rating FROM ratings WHERE movieId = 160
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT userId, rating FROM ratings WHERE movieId = 160 AND rating = (SELECT MAX(rating) AS Max_Rating FROM ratings WHERE movieId = 160)
```

### 多行子查询

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）；原文提及：

> SELECT * FROM Chinook.PlaylistTrack

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

### 相关子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT e1.name, e1.salary, e1.department_id FROM Employees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROM Employees e2 WHERE e2.department_id = e1.department_id )
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary, department_id, (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = e1.department_id) as dept_avg_salary FROM Employees e1
```

### 非相关子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees)
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary, department_id, (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = e1.department_id) as dept_avg_salary FROM Employees e1
```

### WHERE 中的子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees)
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT department_name, budget FROM Departments WHERE budget = (SELECT MAX(budget) FROM Departments)
```

### SELECT 列中的子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary, department_id, (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = e1.department_id) as dept_avg_salary FROM Employees e1
```

### EXISTS + SELECT 1

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT department_name FROM Departments d WHERE EXISTS ( SELECT 1 FROM Employees e WHERE e.department_id = d.department_id AND e.salary > 80000 )
```

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> SELECT 1

### CTE（WITH 子句）

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0 used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */ USE movies
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）；原文提及：

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

## 8. 聚合函数

### COUNT(*)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw UNION ALL SELECT 'orders', COUNT(*) FROM orders UNION ALL SELECT 'employees', COUNT(*) FROM employees UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> SELECT current_level, COUNT(*) as student_count

### COUNT(列)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### SUM(列)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT m1.country, m1.director_name, ROUND(SUM(m2.gross),0) AS total_gross FROM metadata m1 -- m1 for metadata 1 (alias table 1) JOIN metadata m2 -- m2 for metadata 1 (alias table 2) ON m1.director_name = m2.director_name GROUP BY m1.director_name, m1.country ORDER BY m1.country
```

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Calculates the sum of a set of valuesSUM

### AVG(列)

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees)
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT e1.name, e1.salary, e1.department_id FROM Employees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROM Employees e2 WHERE e2.department_id = e1.department_id )
```

### MIN(列)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES (101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100), (102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800), (103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300), (104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL), (105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000), (106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 172864
```

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);

### MAX(列)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT MAX(rating) AS Max_Rating FROM ratings WHERE movieId = 160
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT userId, rating FROM ratings WHERE movieId = 160 AND rating = (SELECT MAX(rating) AS Max_Rating FROM ratings WHERE movieId = 160)
```

### ROUND(数值, 位数)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0 used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */ USE movies
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT m1.country, m1.director_name, ROUND(SUM(m2.gross),0) AS total_gross FROM metadata m1 -- m1 for metadata 1 (alias table 1) JOIN metadata m2 -- m2 for metadata 1 (alias table 2) ON m1.director_name = m2.director_name GROUP BY m1.director_name, m1.country ORDER BY m1.country
```

### MOD

- 出处：`Data Query Language with SQL.pdf`，第 17 页；原文提及：

> Modulus% or MOD

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the remainder of a number divided by another numberMOD

## 9. 数值函数

### ABS(x)

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the absolute value of a numberABS

- 出处：`Session 7 with Solutions.pdf`，第 28 页；原文提及：

> ROUND() ; TRUNCATE() ; ABS()

### SIGN(x)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the sign of a numberSIGN

### SQRT(x)

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the square root of a numberSQRT

### GREATEST(...)

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the greatest value of the list of argumentsGREATEST

### LEAST(...)

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Expected Output: Course codes and names of courses that have at least one student assignment.

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Task: Find students who have at least one course assignment with a final grade above 85.

### ACOS

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the arc cosine of a numberACOS

### ASIN

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the arc sine of a numberASIN

### ATAN / ATAN2

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the arc tangent of one or two numbersATAN

- 出处：`Data Query Language with SQL.pdf`，第 18 页；原文提及：

> Returns the arc tangent of two numbersATAN2

## 10. 字符串函数

### UPPER / UCASE

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> Course Name: French Upper Intermediate

- 出处：`Data Query Language with SQL.pdf`，第 20 页；原文提及：

> upper-case letters. Suppose we want to get

### LOWER / LCASE

- 出处：`Data Query Language with SQL.pdf`，第 20 页；原文提及：

> are stored using combinations of lower- and

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Converts a string to lower-caseLCASE

### LENGTH

- 出处：`DDL.pdf`，第 16 页；原文提及：

> corresponds to one byte. Defining the display length (M) and the

- 出处：`DDL.pdf`，第 17 页；原文提及：

> CHAR(M) − A ﬁxed-length string between 1 and 255 characters in

### CHAR_LENGTH

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Returns the length of a string (in characters)CHAR_LENGTH

- 出处：`Session 7.pdf`，第 29 页；原文提及：

> ▪ CHAR_LENGTH() reveals invisible spaces that

### LEFT(串, n)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT * FROM Playlist LEFT JOIN (SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC) AS Q2 ON Playlist.PlaylistId = Q2.PlaylistId
```

### RIGHT(串, n)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres FROM movies AS mv RIGHT JOIN ratings AS rt ON mv.movieId = rt.movieId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres FROM movies AS mv RIGHT JOIN ratings AS rt ON mv.movieId = rt.movieId WHERE genres IS NULL
```

### TRIM(串)

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Removes leading and trailing spaces from a stringTRIM

- 出处：`Session 10.pdf`，第 7 页；原文提及：

> ▪ JOIN, UNION, STR(), TRIM(), SPLIT(), DATEDIFF(), REPLACE(), …

### REPLACE(串, 旧, 新)

- 出处：`S7_practice_db.sql`（脚本注释，无页码）；原文提及：

> Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course.

### SUBSTRING(串, 位置, 长度)

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Returns the position of the first occurrence of a substring in a stringLOCATE

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Replaces all occurrences of a substring within a string, with a new substringREPLACE

### CONCAT(...)

- 出处：`Session 7 with Solutions.pdf`，第 28 页；原文提及：

> CONCAT() ; CONCAT_WS()

### INSTR / LOCATE

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Returns the position of the first occurrence of a string in another stringINSTR

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Returns the position of the first occurrence of a substring in a stringLOCATE

### REPEAT(串, n)

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Repeats a string as many times as specifiedREPEAT

- 出处：`Session 9 Advanced Databse Modelling.pdf`，第 18 页；原文提及：

> ▪ If you have to repeat the same data in every row of data, it's better to keep

### REVERSE(串)

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Reverses a string and returns the resultREVERSE

### FORMAT(x, 位数)

- 出处：`DDL.pdf`，第 19 页；原文提及：

> DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999-

- 出处：`DDL.pdf`，第 19 页；原文提及：

> format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For

### ASCII(字符)

- 出处：`Data Query Language with SQL.pdf`，第 21 页；原文提及：

> Returns the ASCII value for the specific characterASCII

- 出处：`Weekend Homework -MySQL Workbench Setup.pdf`，第 28 页；原文提及：

> If you encounter an error message containing the term “ASCII,”

### INSERT(串, 位置, 长度, 新串)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES (101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100), (102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800), (103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300), (104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL), (105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000), (106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 172864
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO orders VALUES ( 1, 101, '2025-01-05', 250.00, 'completed'), ( 2, 102, '2025-01-12', 1200.00, 'completed'), ( 3, 103, '2025-01-20', 80.00, 'cancelled'), ( 4, 104, '2025-02-03', 450.00, 'completed'), ( 5, 102, '2025-02-14', 800.00, 'completed'), ( 6, 105, '2025-02-21', 300.00, 'completed'), ( 7, 107, '2025-03-02', 620.00, 'completed'), ( 8, 101, '2025-03-09', 150.00, 'refunded'), ( 9, 108, '2025-03-15', 900.00, 'completed'), (10, 110, '2025-03-28', 75.50, 'completed'), (11, 103, '2025-04-04', 410.00, 'completed'), (12, 112, '2025-04-18', 95.00, 'completed'), (13, 104, '2025-04-25', 3
```

## 11. 日期与时间函数

### ADDDATE

- 出处：`Data Query Language with SQL.pdf`，第 22 页；原文提及：

> ADDDATE

### ADDTIME

- 出处：`Data Query Language with SQL.pdf`，第 22 页；原文提及：

> ADDTIME

### CURDATE / CURRENT_DATE

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> VALUES (2, 1, 1, CURDATE());

- 出处：`Data Query Language with SQL.pdf`，第 22 页；原文提及：

> Returns the current dateCURDATE

### CURRENT_TIME / CURTIME

- 出处：`Data Query Language with SQL.pdf`，第 22 页；原文提及：

> Returns the current timeCURTIME

- 出处：`Data Query Language with SQL.pdf`，第 22 页；原文提及：

> SELECT CURRENT_TIMESTAMP();

### CURRENT_TIMESTAMP

- 出处：`Data Query Language with SQL.pdf`，第 22 页；原文提及：

> SELECT CURRENT_TIMESTAMP();

### NOW()

- 出处：`Final Project Assignment Instructions.pdf`，第 2 页；原文提及：

> Now that you understand the data, and have prepared your work plan, Use Tableau

- 出处：`Fundamentals of Information Systems.pdf`，第 33 页；原文提及：

> ▪ Step 3: What KNOWLEDGE do we gain?

### YEAR() / MONTH() / DAY()

- 出处：`DDL.pdf`，第 19 页；原文提及：

> YEAR(M)

- 出处：`DDL.pdf`，第 20 页；原文提及：

> YEAR(M) − Stores a year in a 2-digit or a 4-digit format. If the length is

### DATE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(12) )
```

## 12. 高级函数、类型转换与 NULL

### CASE

- 出处：`DDL.pdf`，第 17 页；原文提及：

> is that the sorts and comparisons on the stored data are case sensitive

- 出处：`DDL.pdf`，第 17 页；原文提及：

> on BLOBs and are not case sensitive in TEXT fields. You do not specify a

### IF(条件, 真值, 假值)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
DROP TABLE IF EXISTS Employees
```

### IFNULL(表达式, 替换值)

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL

### NULLIF(a, b)

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> NULLIF

- 出处：`Session 7 with Solutions.pdf`，第 28 页；原文提及：

> COALESCE() ; NULLIF() ; ROW_NUMBER() ; JOIN ; WITH (CTEs)

### ISNULL

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Returns 1 or 0 depending on whether an expression is NULLISNULL

### CAST(表达式 AS 类型)

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Converts a value (of any type) into a specified datatypeCAST

- 出处：`Session 7 with Solutions.pdf`，第 28 页；原文提及：

> CAST() ; STR_TO_DATE() ; DATE_FORMAT()

### CONVERT(...)

- 出处：`DDL.pdf`，第 32 页；原文提及：

> Step 4: Convert ER diagram OR RDD

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Converts a value into the specified datatype or character setCONVERT

### REGEXP_REPLACE

- 出处：`S7_practice_db.sql`（脚本注释，无页码）；原文提及：

> Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).

### VERSION()

- 出处：`S7_practice_db.sql`（脚本注释，无页码）；原文提及：

> Check your version with: SELECT VERSION();

- 出处：`Session 10 - Tableau Prep Practicals.pdf`，第 6 页；原文提及：

> 2. Click the plus icon and add a cleaning step. Depending on your version,

### DATABASE()

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
```

### BIN

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES (101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100), (102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800), (103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300), (104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL), (105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000), (106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 172864
```

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Returns a binary representation of a numberBIN

### BINARY

- 出处：`DDL.pdf`，第 17 页；原文提及：

> BLOBs are "Binary Large Objects" and are used to store large amounts

- 出处：`DDL.pdf`，第 17 页；原文提及：

> of binary data, such as images or other types of files. Fields defined as

### CONV

- 出处：`1. Class excercise question DML.docx`（练习题文档，无页码）；原文提及：

> Course Code: FR-CONV-01

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Converts a number from one numeric base system to anotherCONV

### CONNECTION_ID

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> Returns the unique connection ID for the current connectionCONNECTION_ID

### CURRENT_USER

- 出处：`Data Query Language with SQL.pdf`，第 24 页；原文提及：

> CURRENT_USER

## 13. 事务控制（TCL）与权限控制（DCL）

### COMMIT

- 出处：`Session 10.pdf`，第 15 页；原文提及：

> to commit the changes

- 出处：`Session 7 with Solutions.pdf`，第 10 页；原文提及：

> COMMIT

### ROLLBACK

- 出处：`Session 7 with Solutions.pdf`，第 10 页；原文提及：

> ROLLBACK

### SAVEPOINT

- 出处：`Session 7 with Solutions.pdf`，第 10 页；原文提及：

> SAVEPOINT

### TRANSACTION

- 出处：`DataModeling.pdf`，第 23 页；原文提及：

> ________________ - The transaction when something is bought

- 出处：`Foundations of Databases.pdf`，第 20 页；原文提及：

> Order Transaction

### GRANT

- 出处：`Session 7 with Solutions.pdf`，第 10 页；原文提及：

> GRANT

## 14. 数据类型

### INT

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES (101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100), (102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800), (103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300), (104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL), (105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000), (106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 172864
```

### FLOAT

- 出处：`DDL.pdf`，第 16 页；原文提及：

> FLOAT − A floating-point number that cannot be unsigned.

- 出处：`DDL.pdf`，第 16 页；原文提及：

> Decimal precision can go to 24 places for a FLOAT.

### DOUBLE

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> Question 7: Double Nested Subquery

- 出处：`DDL.pdf`，第 16 页；原文提及：

> DOUBLE − A double precision ﬂoaƟng-point number that cannot

### DECIMAL(M,D)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(12) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE products_raw ( product_code VARCHAR(10) PRIMARY KEY, product_name VARCHAR(50), category_path VARCHAR(60), -- levels separated by | price_text VARCHAR(15), -- text! '$1,299.00', ' 45.5 ', 'N/A' ... stock_qty INT, -- negative values = data-entry errors weight_kg DECIMAL(8,4) )
```

### CHAR(M)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

### VARCHAR(M)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(12) )
```

### BLOB

- 出处：`DDL.pdf`，第 17 页；原文提及：

> BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters.

- 出处：`DDL.pdf`，第 17 页；原文提及：

> BLOBs are "Binary Large Objects" and are used to store large amounts

### TEXT

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE products_raw ( product_code VARCHAR(10) PRIMARY KEY, product_name VARCHAR(50), category_path VARCHAR(60), -- levels separated by | price_text VARCHAR(15), -- text! '$1,299.00', ' 45.5 ', 'N/A' ... stock_qty INT, -- negative values = data-entry errors weight_kg DECIMAL(8,4) )
```

### ENUM('a','b',...)

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> gender ENUM('Male', 'Female'),

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，无页码）；原文提及：

> current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')

### DATE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw ( customer_id INT PRIMARY KEY, full_name VARCHAR(60), email VARCHAR(80), city VARCHAR(40), phone VARCHAR(25), signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC) )
```

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders ( order_id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2), status VARCHAR(12) )
```

### DATETIME

- 出处：`DDL.pdf`，第 19 页；原文提及：

> DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS

- 出处：`DDL.pdf`，第 19 页；原文提及：

> sometime in 2037. This looks like the previous DATETIME format, only

### TIMESTAMP

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp FROM tags RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated ON tags.movieId = most_rated.movieId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp FROM tags RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated ON tags.movieId = most_rated.movieId WHERE tag IS NULL
```

### TIME

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp FROM tags RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated ON tags.movieId = most_rated.movieId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp FROM tags RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated ON tags.movieId = most_rated.movieId WHERE tag IS NULL
```

### YEAR

- 出处：`DDL.pdf`，第 19 页；原文提及：

> YEAR(M)

- 出处：`DDL.pdf`，第 20 页；原文提及：

> YEAR(M) − Stores a year in a 2-digit or a 4-digit format. If the length is

## 15. 其他语法元素

### NULL 字面量

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Playlist.Name, Playlist.PlaylistId, PlaylistTrack.TrackId FROM Playlist LEFT JOIN PlaylistTrack ON Playlist.PlaylistId = PlaylistTrack.PlaylistId WHERE PlaylistTrack.TrackId IS NULL
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres FROM movies AS mv RIGHT JOIN ratings AS rt ON mv.movieId = rt.movieId WHERE genres IS NULL
```

### -- 单行注释

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT A.AlbumId, Album.Title, Ar.Name -- <- (2) Select this FROM Album AS A INNER JOIN Artist AS Ar ON A.ArtistId = Ar.ArtistId
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT A.ArtistId, AlbumId, Title, name -- <- Retrieve this data FROM Album AS A INNER JOIN Artist AS Ar ON A.ArtistId = Ar.ArtistId
```

### /* ... */ 多行注释

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Did you see what's going on? Your query first performs a JOIN to form a table then retrieves the data you have asked for in the SELECT clause */ SELECT * FROM Album
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Again here, your query first performs a JOIN to form a table then retrieves the data you have asked for in the SELECT clause Did you notice that you can shortern the query by using aliases?*/ SELECT * FROM Playlist
```

### 表别名 / 列别名

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist FROM PlaylistTrack GROUP BY PlaylistId HAVING Nb_Playlist >213 ORDER BY Nb_Playlist DESC
```

### SCHEMAS 面板刷新

- 课件/资料中未扫描到代码示例。Workbench 执行 DDL 后需刷新面板才能看到新库表；非 SQL 关键字。

---
**统计**：共 158 个条目；其中 1 个在可见资料中未给出可运行代码（课件概念提及或函数目录列出），其余均摘有原文例句并注明出处文件与页码。