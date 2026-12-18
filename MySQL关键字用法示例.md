# MySQL 关键字真实用法与完整知识点摘录（扫描仓库内可见资料）

> 本文件对 [`MySQL关键字清单.md`](./MySQL关键字清单.md) 中的每个元素，扫描仓库内可见资料并**按块摘录完整内容**：
> - SQL 脚本：完整语句；
> - PDF 课件：命中关键字所在页的完整知识点块，注明文件名与页码；
> - DOCX 练习题：整道题目 + 嵌入的参考答案；期中试卷：题干选项 + 配对正确答案；
> - 英文课件/题目下方附中文翻译；SQL 语句、关键字、表名和字段名保持原样。
> 排除在外的 141 MB 大 SQL 未参与扫描。

## 1. DDL — 数据库对象定义

### CREATE DATABASE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice
 CHARACTER SET utf8mb4
 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 28 页（完整知识点块）

**课件原文**

> 28
> Queries:
> Create Database License_project;
> use License_project;
> CREATE TABLE applicant_details (
> citizen_id int(10),
> applicant_name varchar(50),
> phone_number int(10),
> age int(3),
> PRIMARY KEY (citizen_id) );
> CREATE TABLE license_list (
> citizen_id int(10),
> applicant_name varchar(50),
> license_number int(10),
> PRIMARY KEY (license_number),
> FOREIGN KEY (citizen_id)
> REFERENCES applicant_details
> (citizen_id));
> Step 3: Create table using SQL
> applicant_details
> citizen_id
> applicant_name
> phone_number
> age
> license_list
> citizen_id
> applicant_name
> license_numberForeign key

**中文翻译**

> 28 查询：Create Database License_project; 使用 License_project； CREATE TABLE applicant_details ( citizen_id int(10), applicant_name varchar(50), phone_number int(10), age int(3), PRIMARY KEY (citizen_id) ); CREATE TABLE license_list ( citizen_id int(10), applicant_name varchar(50), license_number int(10), PRIMARY KEY (license_number), FOREIGN KEY (citizen_id) REFERENCES applicant_details (citizen_id)); 步骤 3：使用 SQL 创建表 applicant_details citizen_id applicant_name phone_number age license_list citizen_id applicant_name 许可证_编号外键

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 21 题（题干选项 + 正确答案）

**题目（英文原文）**

> 21. Which SQL command creates a new database?
> A) CREATE DATABASE
> B) MAKE DATABASE
> C) NEW DATABASE
> D) BUILD DATABASE

**题目（中文翻译）**

> 21. 哪个 SQL 命令创建一个新数据库？ A) CREATE DATABASE B) 创建数据库 C) 新数据库 D) 构建数据库

**正确答案**：A) CREATE DATABASE

### USE

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
USE movies
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 3: Subquery in SELECT Clause
> Task: Show each student's name and how their enrollment date compares to the average enrollment date of all students.
> Expected Output: Student name, their enrollment date, and the average enrollment date of all students.

**题目（中文翻译）**

> 问题3：SELECT子句中的子查询 Task: Show each student's name and how their enrollment date compares to the average enrollment date of all students. Expected Output: Student name, their enrollment date, and the average enrollment date of all students.


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 10 题（题干选项 + 正确答案）

**题目（英文原文）**

> 10. Which SQL command is used to remove a table from the database?
> A) DELETE
> B) DROP
> C) REMOVE
> D) ERASE

**题目（中文翻译）**

> 10. 哪个 SQL 命令用于从数据库中删除表？ A) DELETE B) DROP C) 删除 D) 删除

**正确答案**：B) DROP

### DROP DATABASE IF EXISTS

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

### CREATE TABLE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

- 出处：`Question_with_Answers-2025mid_term_SET_B(updated).docx`，第 21 题（题干选项 + 正确答案）

**题目（英文原文）**

> 21. To create a new table in SQL, you use:

**题目（中文翻译）**

> 21. To create a new table in SQL, you use:

**正确答案**：A) CREATE TABLE

### DROP TABLE IF EXISTS

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
DROP TABLE IF EXISTS Employees
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 30 题（题干选项 + 正确答案）

**题目（英文原文）**

> 30. To remove a table and all its data from the database, you use:
> A) DELETE TABLE
> B) DROP TABLE
> C) REMOVE TABLE
> D) ERASE TABLE

**题目（中文翻译）**

> 30. To remove a table and all its data from the database, you use: A) DELETE TABLE B) DROP TABLE C) REMOVE TABLE D) ERASE TABLE

**正确答案**：B) DROP TABLE

### ALTER TABLE

- 出处：`DDL.pdf`，第 26 页（完整知识点块）

**课件原文**

> ALTER TABLE statement
> 26
> ALTER is used to alter the structure
> of the database. This change could
> be either to modify the
> characteristics of an existing
> attribute or probably to add a new
> attribute.
> Syntax:
> ALTER TABLE table_name ADD
> column_name COLUMN-definition;
> SQL query:
> ALTER TABLE license_data1
> ADD(gender varchar(50));

**中文翻译**

> ALTER TABLE 语句 26 ALTER 用于更改数据库的结构。此更改可以是修改现有属性的特征，也可以是添加新属性。语法：ALTER TABLE 表名 ADD column_name COLUMN-definition; SQL 查询：ALTER TABLE license_data1 ADD(gender varchar(50));

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 24 题（题干选项 + 正确答案）

**题目（英文原文）**

> 24. The SQL command to add a new column to an existing table is:
> A) ADD COLUMN
> B) MODIFY TABLE
> C) ALTER TABLE
> D) UPDATE TABLE

**题目（中文翻译）**

> 24. 向现有表添加新列的 SQL 命令为： A) ADD COLUMN B) MODIFY TABLE C) ALTER TABLE D) UPDATE TABLE

**正确答案**：C) ALTER TABLE

### TRUNCATE

- 出处：`DDL.pdf`，第 12 页（完整知识点块）

**课件原文**

> DDL commands
> 12
> DDL is short name of Data Definition Language,
> which deals with database schemas and
> descriptions, of how the data should reside in the
> database.
> • CREATE - to create a database and its objects like
> (table, index, views, store procedure, function,
> and triggers)
> • ALTER - alters the structure of the existing
> database
> • DROP - delete objects from the database
> • TRUNCATE - remove all records from a table,
> including all spaces allocated for the records are
> removed
> • COMMENT - add comments to the data
> dictionary
> • RENAME - rename an object
> DDL commands
> DROP
> ALTER
> CREATE
> TRUNCATE
> COMMENT
> RENAME

**中文翻译**

> DDL 命令 12 DDL 是数据定义语言的简称，它处理数据库模式和 descriptions, of how the data should reside in the 数据库。 • CREATE - 创建数据库及其对象（如 (table, index, views, store procedure, function, 和触发器） • ALTER - 更改现有 database 的结构 • DROP - 从数据库 • TRUNCATE - remove all records from a table, 中删除对象，包括为记录分配的所有空间为 removed • COMMENT - 向数据添加注释 dictionary • RENAME - 重命名对象 DDL 命令 DROP ALTER CREATE TRUNCATE COMMENT RENAME

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 25 题（题干选项 + 正确答案）

**题目（英文原文）**

> 25. Which command permanently removes all records from a table?
> A) DELETE
> B) REMOVE
> C) DROP
> D) TRUNCATE

**题目（中文翻译）**

> 25. 哪个命令会永久删除表中的所有记录？ A) DELETE B) 移除 C) DROP D) TRUNCATE

**正确答案**：D) TRUNCATE

### RENAME

- 出处：`DDL.pdf`，第 12 页（完整知识点块）

**课件原文**

> DDL commands
> 12
> DDL is short name of Data Definition Language,
> which deals with database schemas and
> descriptions, of how the data should reside in the
> database.
> • CREATE - to create a database and its objects like
> (table, index, views, store procedure, function,
> and triggers)
> • ALTER - alters the structure of the existing
> database
> • DROP - delete objects from the database
> • TRUNCATE - remove all records from a table,
> including all spaces allocated for the records are
> removed
> • COMMENT - add comments to the data
> dictionary
> • RENAME - rename an object
> DDL commands
> DROP
> ALTER
> CREATE
> TRUNCATE
> COMMENT
> RENAME

**中文翻译**

> DDL 命令 12 DDL 是数据定义语言的简称，它处理数据库模式和 descriptions, of how the data should reside in the 数据库。 • CREATE - 创建数据库及其对象（如 (table, index, views, store procedure, function, 和触发器） • ALTER - 更改现有 database 的结构 • DROP - 从数据库 • TRUNCATE - remove all records from a table, 中删除对象，包括为记录分配的所有空间为 removed • COMMENT - 向数据添加注释 dictionary • RENAME - 重命名对象 DDL 命令 DROP ALTER CREATE TRUNCATE COMMENT RENAME

### COMMENT

- 出处：`DDL.pdf`，第 12 页（完整知识点块）

**课件原文**

> DDL commands
> 12
> DDL is short name of Data Definition Language,
> which deals with database schemas and
> descriptions, of how the data should reside in the
> database.
> • CREATE - to create a database and its objects like
> (table, index, views, store procedure, function,
> and triggers)
> • ALTER - alters the structure of the existing
> database
> • DROP - delete objects from the database
> • TRUNCATE - remove all records from a table,
> including all spaces allocated for the records are
> removed
> • COMMENT - add comments to the data
> dictionary
> • RENAME - rename an object
> DDL commands
> DROP
> ALTER
> CREATE
> TRUNCATE
> COMMENT
> RENAME

**中文翻译**

> DDL 命令 12 DDL 是数据定义语言的简称，它处理数据库模式和 descriptions, of how the data should reside in the 数据库。 • CREATE - 创建数据库及其对象（如 (table, index, views, store procedure, function, 和触发器） • ALTER - 更改现有 database 的结构 • DROP - 从数据库 • TRUNCATE - remove all records from a table, 中删除对象，包括为记录分配的所有空间为 removed • COMMENT - 向数据添加注释 dictionary • RENAME - 重命名对象 DDL 命令 DROP ALTER CREATE TRUNCATE COMMENT RENAME

### INDEX

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 8 题（题干选项 + 正确答案）

**题目（英文原文）**

> 8. Which database feature creates an optimized access path to quickly retrieve specific records from large tables?
> A) View
> B) Index
> C) Stored Procedure
> D) Foreign Key

**题目（中文翻译）**

> 8. 哪个数据库功能创建了优化的访问路径以从大型表中快速检索特定记录？ A) 查看 B) Index C) 存储过程 D) Foreign Key

**正确答案**：B) Index

### CONSTRAINT

- 出处：`Advanced-Data Manipulation 1.pdf`，第 18 页（完整知识点块）

**课件原文**

> Foreign key
> 18
> The FOREIGN KEY constraint is used to prevent actions
> that would destroy links between tables. A FOREIGN KEY
> is a field (or collection of fields) in one table, that refers
> to the PRIMARY KEY in another table. The table with the
> foreign key is called the child table, and the table with
> the primary key is called the referenced or parent table.
> Here in the license example, the phone is the foreign
> keys in the Applicant details table which is the primary
> key of Traffic violation.
> Syntax:
> CREATE TABLE license_data (
> ID int(10),
> name_ varchar(50),
> age int(10),
> city varchar(50),
> eligible varchar(30),
> phone int(10),
> PRIMARY KEY (ID),
> FOREIGN KEY (phone) REFERENCES traffic_voilation
> (phone));
> Traffic violation
> name
> ID
> phone
> Applicant details
> ID
> Name
> phone
> board
> destination
> ER diagram
> Applicant
> details
> IDName
> Phone
> number Age
> Traffic violationLicense approval
> IDName
> Phone
> number

**中文翻译**

> 外键 18 FOREIGN KEY 约束用于防止破坏表之间链接的操作。另一个表中主键的外键 is a field (or collection of fields) in one table, that refers。主键为 foreign key is called the child table, and the table with 的表称为引用表或父表。 Here in the license example, the phone is the foreign 是申请人详细信息表中的键，该表是交通违规的主键。语法：CREATE TABLE license_data ( ID int(10), name_ varchar(50), age int(10), city varchar(50), eligible varchar(30), phone int(10), PRIMARY KEY (ID), FOREIGN KEY (phone) REFERENCES traffic_voilation（电话））；交通违规 name ID phone 申请人详情 ID Name phone board destination ER 图 Applicant details IDName Phone 号码 年龄 交通违规许可证审批 IDName Phone number

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 23 题（题干选项 + 正确答案）

**题目（英文原文）**

> 23. Which constraint ensures a column cannot have NULL values?
> A) UNIQUE
> B) NOT NULL
> C) PRIMARY KEY
> D) CHECK

**题目（中文翻译）**

> 23. 哪个约束确保列不能有 NULL 值？ A) UNIQUE B) NOT NULL C) PRIMARY KEY D) 检查

**正确答案**：B) NOT NULL

### CHARACTER SET

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice
 CHARACTER SET utf8mb4
 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

### COLLATE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice
 CHARACTER SET utf8mb4
 COLLATE utf8mb4_0900_ai_ci
```

## 2. 表约束（Constraints）

### PRIMARY KEY

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 17 题（题干选项 + 正确答案）

**题目（英文原文）**

> 17. Which key uniquely identifies each record in a table?
> A) Foreign key
> B) Primary key
> C) Candidate key
> D) Alternate key

**题目（中文翻译）**

> 17. 哪个键唯一标识表中的每条记录？ A) Foreign key B) Primary key C) Candidate key D) Alternate key

**正确答案**：B) Primary key

### FOREIGN KEY

- 出处：`Advanced-Data Manipulation 1.pdf`，第 18 页（完整知识点块）

**课件原文**

> Foreign key
> 18
> The FOREIGN KEY constraint is used to prevent actions
> that would destroy links between tables. A FOREIGN KEY
> is a field (or collection of fields) in one table, that refers
> to the PRIMARY KEY in another table. The table with the
> foreign key is called the child table, and the table with
> the primary key is called the referenced or parent table.
> Here in the license example, the phone is the foreign
> keys in the Applicant details table which is the primary
> key of Traffic violation.
> Syntax:
> CREATE TABLE license_data (
> ID int(10),
> name_ varchar(50),
> age int(10),
> city varchar(50),
> eligible varchar(30),
> phone int(10),
> PRIMARY KEY (ID),
> FOREIGN KEY (phone) REFERENCES traffic_voilation
> (phone));
> Traffic violation
> name
> ID
> phone
> Applicant details
> ID
> Name
> phone
> board
> destination
> ER diagram
> Applicant
> details
> IDName
> Phone
> number Age
> Traffic violationLicense approval
> IDName
> Phone
> number

**中文翻译**

> 外键 18 FOREIGN KEY 约束用于防止破坏表之间链接的操作。另一个表中主键的外键 is a field (or collection of fields) in one table, that refers。主键为 foreign key is called the child table, and the table with 的表称为引用表或父表。 Here in the license example, the phone is the foreign 是申请人详细信息表中的键，该表是交通违规的主键。语法：CREATE TABLE license_data ( ID int(10), name_ varchar(50), age int(10), city varchar(50), eligible varchar(30), phone int(10), PRIMARY KEY (ID), FOREIGN KEY (phone) REFERENCES traffic_voilation（电话））；交通违规 name ID phone 申请人详情 ID Name phone board destination ER 图 Applicant details IDName Phone 号码 年龄 交通违规许可证审批 IDName Phone number

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
SQL Script copy:
-- Create Database
CREATE DATABASE FCI_Institute;
USE FCI_Institute;
-- Table 1: Students information
CREATE TABLE Students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
gender ENUM('Male', 'Female'),
date_of_birth DATE,
nationality VARCHAR(50),
id_number VARCHAR(18) UNIQUE,
wechat_id VARCHAR(50),
phone_number VARCHAR(20),
enrollment_date DATE,
current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')
);
-- Table 2: Courses information
CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_name VARCHAR(100) NOT NULL,
language_level ENUM('A1', 'A2', 'B1', 'B2', 'C1'),
course_hours INT,
fee_amount DECIMAL(10,2),
start_date DATE,
end_date DATE,
schedule_info VARCHAR(100),
max_capacity INT,
is_active BOOLEAN DEFAULT TRUE
);
-- Table 3: Instructors information
CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
employee_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
nationality VARCHAR(50),
specialization VARCHAR(100),
hire_date DATE,
phone_number VARCHAR(20),
email VARCHAR(100),
monthly_salary DECIMAL(10,2), …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 8 题（题干选项 + 正确答案）

**题目（英文原文）**

> 8. Which database feature creates an optimized access path to quickly retrieve specific records from large tables?
> A) View
> B) Index
> C) Stored Procedure
> D) Foreign Key

**题目（中文翻译）**

> 8. 哪个数据库功能创建了优化的访问路径以从大型表中快速检索特定记录？ A) 查看 B) Index C) 存储过程 D) Foreign Key

**正确答案**：B) Index

### REFERENCES

- 出处：`Advanced-Data Manipulation 1.pdf`，第 13 页（完整知识点块）

**课件原文**

> Best practices for sub-queries in SQL
> Organization 组
> 织
> 1. Use JOINs when possible - they're often more efficient
> 2. Limit subquery results - use WHERE clauses to restrict data
> 3. Test subqueries separately - ensure they work before nesting
> 4. Consider performance - correlated subqueries can be slow on large datasets
> Key Points About Subqueries:
> 1.Single-value subqueries: Use with =, >, <, >=, <= when subquery returns one value
> 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values
> 3.Correlated subqueries: Subquery references the outer query - runs once for each row
> 4.Non-correlated subqueries: Independent of outer query - runs once
> 5.EXISTS/NOT EXISTS: Check if subquery returns any rows

**中文翻译**

> SQL 组织组织中子查询的最佳实践 1. 尽可能使用 JOIN - 它们通常更高效 2. 限制子查询结果 - 使用 WHERE 子句来限制数据 3. 单独测试子查询 - 确保它们在嵌套之前工作 4. 考虑性能 - 相关子查询在大型数据集上可能会很慢 关于子查询的要点： 1. 单值子查询：子查询返回时与 =、>、<、>=、<= 一起使用一个值 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values 3.相关子查询：子查询引用外部查询 - 每行运行一次 4.非相关子查询：独立于外部查询 - 运行一次 5.EXISTS/NOT EXISTS：检查子查询是否返回任何行

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
SQL Script copy:
-- Create Database
CREATE DATABASE FCI_Institute;
USE FCI_Institute;
-- Table 1: Students information
CREATE TABLE Students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
gender ENUM('Male', 'Female'),
date_of_birth DATE,
nationality VARCHAR(50),
id_number VARCHAR(18) UNIQUE,
wechat_id VARCHAR(50),
phone_number VARCHAR(20),
enrollment_date DATE,
current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')
);
-- Table 2: Courses information
CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_name VARCHAR(100) NOT NULL,
language_level ENUM('A1', 'A2', 'B1', 'B2', 'C1'),
course_hours INT,
fee_amount DECIMAL(10,2),
start_date DATE,
end_date DATE,
schedule_info VARCHAR(100),
max_capacity INT,
is_active BOOLEAN DEFAULT TRUE
);
-- Table 3: Instructors information
CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
employee_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
nationality VARCHAR(50),
specialization VARCHAR(100),
hire_date DATE,
phone_number VARCHAR(20),
email VARCHAR(100),
monthly_salary DECIMAL(10,2), …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 18 题（题干选项 + 正确答案）

**题目（英文原文）**

> 18. A key that references the primary key of another table is called:
> A) Super key
> B) Foreign key
> C) Composite key
> D) Unique key

**题目（中文翻译）**

> 18.引用另一个表的主键的键称为：A) Super key B) Foreign key C) Composite key D) Unique key

**正确答案**：B) Foreign key

### UNIQUE

- 出处：`DDL.pdf`，第 22 页（完整知识点块）

**课件原文**

> 22
> DBMS Keys
> • Keys play an important role in the
> relational database.
> • It is used to uniquely identify any
> record or row of data from the
> table. It is also used to establish
> and identify relationships between
> tables.
> • For example: In Passenger_details
> table, ID is used as a key because it
> is unique for each student. In the
> table, phone_number is key since
> they are unique for each person.
> Passenger_details
> ID
> name
> phone_number
> board
> destination
> key
> key

**中文翻译**

> 22 DBMS 键 • 键在关系数据库中发挥着重要作用。 • 它用于唯一标识表中的任何记录或数据行。它还用于建立和识别表之间的关系。 • 例如：在Passenger_details 中，table, ID is used as a key because it 对于每个学生来说都是唯一的。在 table, phone_number is key since 中，它们对于每个人来说都是独一无二的。 Passenger_details ID name phone_number board destination key key

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 17 题（题干选项 + 正确答案）

**题目（英文原文）**

> 17. Which key uniquely identifies each record in a table?
> A) Foreign key
> B) Primary key
> C) Candidate key
> D) Alternate key

**题目（中文翻译）**

> 17. 哪个键唯一标识表中的每条记录？ A) Foreign key B) Primary key C) Candidate key D) Alternate key

**正确答案**：B) Primary key

### NOT NULL

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 1:
-- Q1 Solution
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
-- Q2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Q3 Solution
SELECT
full_name,
enrollment_date,
(SELECT AVG(enrollment_date) FROM Students) as avg_enrollment_date
FROM Students;
-- Q4 Solution
SELECT DISTINCT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate > (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Q5 Solution
SELECT employee_code, full_name
FROM Instructors
WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);
-- Q6 Solution
SELECT student_code, full_name
FROM Students s
WHERE EXISTS (
SELECT 1
FROM Course_Assignments ca
WHERE ca.student_id = s.student_id
AND ca.final_grade > 85
);
-- Q7 Solution
SELECT course_code, course_name, fee_amount
FROM Courses
WHERE fee_amount = (SELECT MAX(fee_amount) FROM Courses);
-- Q8 Solution
SELECT full_name
FROM Students
WHERE student_id IN (
SELECT stude …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 23 题（题干选项 + 正确答案）

**题目（英文原文）**

> 23. Which constraint ensures a column cannot have NULL values?
> A) UNIQUE
> B) NOT NULL
> C) PRIMARY KEY
> D) CHECK

**题目（中文翻译）**

> 23. 哪个约束确保列不能有 NULL 值？ A) UNIQUE B) NOT NULL C) PRIMARY KEY D) 检查

**正确答案**：B) NOT NULL

### CHECK

- 出处：`S7_practice_db.sql`（脚本注释，无页码）

**课件原文**

> Check your version with: SELECT VERSION();

**中文翻译**

> 使用以下命令检查您的版本：SELECT VERSION();

- 出处：`Advanced-Data Manipulation 1.pdf`，第 10 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Subquery Operators
> IN: Checks if a value matches any value in a list
> EXISTS: Tests for the existence of rows
> ANY/SOME: Compares a value to any value in a list
> ALL: Compares a value to all values in a list

**中文翻译**

> SQL 组织中子查询简介 子查询运算符 IN：检查某个值是否与列表中的任何值匹配 EXISTS：测试行是否存在 ANY/SOME：将某个值与列表中的任意值进行比较 ALL：将某个值与列表中的所有值进行比较

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 23 题（题干选项 + 正确答案）

**题目（英文原文）**

> 23. Which constraint ensures a column cannot have NULL values?
> A) UNIQUE
> B) NOT NULL
> C) PRIMARY KEY
> D) CHECK

**题目（中文翻译）**

> 23. 哪个约束确保列不能有 NULL 值？ A) UNIQUE B) NOT NULL C) PRIMARY KEY D) 检查

**正确答案**：B) NOT NULL

### DEFAULT

- 出处：`DDL.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Understanding different branches of SQL:
> DML, DQL, and DDL
> 2. SQL query structure and its key elements
> 3. Creating, deleting, and inserting tables
> 4. Exploring an RDBMS schema
> Activity: Practical Exercise with MySQL Workbench
> Reference: Friedrichsen, L., Ruffolo, L., Monk, E., Starks, J.L., Pratt,
> P.J., Last, M.Z., 2021. Concepts of Database Management | 10th
> Edition. Cengage Learning.
> Purchase 购买：
> https://www.cengageasia.com/title/default/detail?isbn=9780357422083

**中文翻译**

> Contents 组织 组织 1. 了解 SQL 的不同分支：DML、DQL 和 DDL 2. SQL 查询结构及其关键元素 3. 创建、删除和插入表 4. 探索 RDBMS 模式 活动：MySQL Workbench 实践练习 参考：Friedrichsen, L.、Ruffolo, L.、Monk, E.、Starks, J.L.、Pratt, P.J.、Last, M.Z.、 2021.数据库管理的概念 |第 10 版。参与学习。购买购买： https://www.cengageasia.com/title/default/detail?isbn=9780357422083

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
SQL Script copy:
-- Create Database
CREATE DATABASE FCI_Institute;
USE FCI_Institute;
-- Table 1: Students information
CREATE TABLE Students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
gender ENUM('Male', 'Female'),
date_of_birth DATE,
nationality VARCHAR(50),
id_number VARCHAR(18) UNIQUE,
wechat_id VARCHAR(50),
phone_number VARCHAR(20),
enrollment_date DATE,
current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')
);
-- Table 2: Courses information
CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_name VARCHAR(100) NOT NULL,
language_level ENUM('A1', 'A2', 'B1', 'B2', 'C1'),
course_hours INT,
fee_amount DECIMAL(10,2),
start_date DATE,
end_date DATE,
schedule_info VARCHAR(100),
max_capacity INT,
is_active BOOLEAN DEFAULT TRUE
);
-- Table 3: Instructors information
CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
employee_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
nationality VARCHAR(50),
specialization VARCHAR(100),
hire_date DATE,
phone_number VARCHAR(20),
email VARCHAR(100),
monthly_salary DECIMAL(10,2), …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 28 题（题干选项 + 正确答案）

**题目（英文原文）**

> 28. What is the purpose of the UNIQUE constraint?
> A) Prevents NULL values
> B) Ensures all values are different
> C) Links to another table
> D) Sets default values

**题目（中文翻译）**

> 28. UNIQUE 约束的目的是什么？ A) Prevents NULL values B) Ensures all values are different C) Links to another table D) Sets default values

**正确答案**：B) Ensures all values are different

### AUTO_INCREMENT

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
SQL Script copy:
-- Create Database
CREATE DATABASE FCI_Institute;
USE FCI_Institute;
-- Table 1: Students information
CREATE TABLE Students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
gender ENUM('Male', 'Female'),
date_of_birth DATE,
nationality VARCHAR(50),
id_number VARCHAR(18) UNIQUE,
wechat_id VARCHAR(50),
phone_number VARCHAR(20),
enrollment_date DATE,
current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')
);
-- Table 2: Courses information
CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_name VARCHAR(100) NOT NULL,
language_level ENUM('A1', 'A2', 'B1', 'B2', 'C1'),
course_hours INT,
fee_amount DECIMAL(10,2),
start_date DATE,
end_date DATE,
schedule_info VARCHAR(100),
max_capacity INT,
is_active BOOLEAN DEFAULT TRUE
);
-- Table 3: Instructors information
CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
employee_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
nationality VARCHAR(50),
specialization VARCHAR(100),
hire_date DATE,
phone_number VARCHAR(20),
email VARCHAR(100),
monthly_salary DECIMAL(10,2), …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 26 题（题干选项 + 正确答案）

**题目（英文原文）**

> 26. What does AUTO_INCREMENT do in MySQL?
> A) Automatically deletes old records
> B) Automatically generates unique numbers
> C) Automatically backs up data
> D) Automatically creates indexes

**题目（中文翻译）**

> 26. AUTO_INCREMENT在MySQL中起什么作用？ A) 自动删除旧记录 B) Automatically generates unique numbers C) 自动备份数据 D) 自动创建索引

**正确答案**：B) Automatically generates unique numbers

## 3. DML — 数据操纵

### INSERT INTO

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES
(101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100),
(102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800),
(103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300),
(104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL),
(105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000),
(106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 1728649800),
(107, 'Chen Jie', 'chen.jie@hit.edu.cn', '', '138-0000-3333', '08/05/2024', 1733384700),
(108, 'Omar Haddad', NULL, 'Paris', '+33 6 98 76 54 32', '30/05/2024', 1725207600),
(109, 'zhang min', 'zhang.min@example.com', 'Harbin', '139 0000 2222', '2024-06-14', 1735380000),
(110, 'Sofia Rossi', 'sofia.rossi@example.it', 'Milan', 'N/A', '01/07/2024', 1724076600),
(111, 'Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1717413060),
(112, 'Lucas Martin', 'lucas.martin@example.fr', 'NULL', '0700000000', '13/07/2024', 1735687800)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 1. Insert a new student:
> Student Code: STU2024004
> Name: Chen Wei
> Gender: Male
> Nationality: Chinese
> Level: A2

**题目（中文翻译）**

> 1. 插入一名新学生： 学生号：STU2024004 姓名：陈伟 性别：男 国籍：中国 级别：A2

**参考答案**（SQL 原样）

```sql
Date of Birth: 2001-07-15
INSERT INTO Students (student_code, full_name, gender, date_of_birth, nationality, current_level)
VALUES ('STU2024004', 'Chen Wei', 'Male', '2001-07-15', 'Chinese', 'A2');
```

### VALUES

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES
(101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100),
(102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800),
(103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300),
(104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL),
(105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000),
(106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 1728649800),
(107, 'Chen Jie', 'chen.jie@hit.edu.cn', '', '138-0000-3333', '08/05/2024', 1733384700),
(108, 'Omar Haddad', NULL, 'Paris', '+33 6 98 76 54 32', '30/05/2024', 1725207600),
(109, 'zhang min', 'zhang.min@example.com', 'Harbin', '139 0000 2222', '2024-06-14', 1735380000),
(110, 'Sofia Rossi', 'sofia.rossi@example.it', 'Milan', 'N/A', '01/07/2024', 1724076600),
(111, 'Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1717413060),
(112, 'Lucas Martin', 'lucas.martin@example.fr', 'NULL', '0700000000', '13/07/2024', 1735687800)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 10 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Subquery Operators
> IN: Checks if a value matches any value in a list
> EXISTS: Tests for the existence of rows
> ANY/SOME: Compares a value to any value in a list
> ALL: Compares a value to all values in a list

**中文翻译**

> SQL 组织中子查询简介 子查询运算符 IN：检查某个值是否与列表中的任何值匹配 EXISTS：测试行是否存在 ANY/SOME：将某个值与列表中的任意值进行比较 ALL：将某个值与列表中的所有值进行比较

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 1. Insert a new student:
> Student Code: STU2024004
> Name: Chen Wei
> Gender: Male
> Nationality: Chinese
> Level: A2

**题目（中文翻译）**

> 1. 插入一名新学生： 学生号：STU2024004 姓名：陈伟 性别：男 国籍：中国 级别：A2

**参考答案**（SQL 原样）

```sql
Date of Birth: 2001-07-15
INSERT INTO Students (student_code, full_name, gender, date_of_birth, nationality, current_level)
VALUES ('STU2024004', 'Chen Wei', 'Male', '2001-07-15', 'Chinese', 'A2');
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 23 题（题干选项 + 正确答案）

**题目（英文原文）**

> 23. Which constraint ensures a column cannot have NULL values?
> A) UNIQUE
> B) NOT NULL
> C) PRIMARY KEY
> D) CHECK

**题目（中文翻译）**

> 23. 哪个约束确保列不能有 NULL 值？ A) UNIQUE B) NOT NULL C) PRIMARY KEY D) 检查

**正确答案**：B) NOT NULL

### UPDATE

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 24 题（题干选项 + 正确答案）

**题目（英文原文）**

> 24. The SQL command to add a new column to an existing table is:
> A) ADD COLUMN
> B) MODIFY TABLE
> C) ALTER TABLE
> D) UPDATE TABLE

**题目（中文翻译）**

> 24. 向现有表添加新列的 SQL 命令为： A) ADD COLUMN B) MODIFY TABLE C) ALTER TABLE D) UPDATE TABLE

**正确答案**：C) ALTER TABLE

### SET

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice
 CHARACTER SET utf8mb4
 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 13 页（完整知识点块）

**课件原文**

> Best practices for sub-queries in SQL
> Organization 组
> 织
> 1. Use JOINs when possible - they're often more efficient
> 2. Limit subquery results - use WHERE clauses to restrict data
> 3. Test subqueries separately - ensure they work before nesting
> 4. Consider performance - correlated subqueries can be slow on large datasets
> Key Points About Subqueries:
> 1.Single-value subqueries: Use with =, >, <, >=, <= when subquery returns one value
> 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values
> 3.Correlated subqueries: Subquery references the outer query - runs once for each row
> 4.Non-correlated subqueries: Independent of outer query - runs once
> 5.EXISTS/NOT EXISTS: Check if subquery returns any rows

**中文翻译**

> SQL 组织组织中子查询的最佳实践 1. 尽可能使用 JOIN - 它们通常更高效 2. 限制子查询结果 - 使用 WHERE 子句来限制数据 3. 单独测试子查询 - 确保它们在嵌套之前工作 4. 考虑性能 - 相关子查询在大型数据集上可能会很慢 关于子查询的要点： 1. 单值子查询：子查询返回时与 =、>、<、>=、<= 一起使用一个值 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values 3.相关子查询：子查询引用外部查询 - 每行运行一次 4.非相关子查询：独立于外部查询 - 运行一次 5.EXISTS/NOT EXISTS：检查子查询是否返回任何行

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 28 题（题干选项 + 正确答案）

**题目（英文原文）**

> 28. What is the purpose of the UNIQUE constraint?
> A) Prevents NULL values
> B) Ensures all values are different
> C) Links to another table
> D) Sets default values

**题目（中文翻译）**

> 28. UNIQUE 约束的目的是什么？ A) Prevents NULL values B) Ensures all values are different C) Links to another table D) Sets default values

**正确答案**：B) Ensures all values are different

### DELETE

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 10 题（题干选项 + 正确答案）

**题目（英文原文）**

> 10. Which SQL command is used to remove a table from the database?
> A) DELETE
> B) DROP
> C) REMOVE
> D) ERASE

**题目（中文翻译）**

> 10. 哪个 SQL 命令用于从数据库中删除表？ A) DELETE B) DROP C) 删除 D) 删除

**正确答案**：B) DROP

### MERGE

- 出处：`Data Manipulation Language.pdf`，第 8 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 8
> DML is short name of Data Manipulation Language
> which deals with data manipulation and includes
> most common SQL statements such INSERT,
> UPDATE, DELETE, etc., and it is used to store,
> modify, retrieve, delete and update data in a
> database.
> • INSERT - insert data into a table
> • UPDATE - updates existing data within a table
> • DELETE - Delete all records from a database table
> • MERGE - UPSERT operation (insert or update)
> • CALL - call a PL/SQL or Java subprogram
> • EXPLAIN PLAN - interpretation of the data access
> path
> • LOCK TABLE - concurrency Control
> DML commands
> UPDATE
> INSERT
> DELETE
> MERGE
> CALL
> EXPLAIN PLAN
> LOCK TABLE

**中文翻译**

> DML - 数据操作语言 8 DML 是数据操作语言的简称，它处理数据操作，包括 most common SQL statements such INSERT, UPDATE, DELETE, etc., and it is used to store, modify, retrieve, delete and update data in a 数据库。 • INSERT - 将数据插入表中 • UPDATE - 更新表中的现有数据 • DELETE - 删除数据库表中的所有记录 • MERGE - UPSERT operation (insert or update) • CALL - 调用 PL/SQL 或 Java 子程序 • EXPLAIN PLAN - 解释数据访问 path • LOCK TABLE - 并发控制 DML 命令 UPDATE INSERT DELETE MERGE CALL EXPLAIN计划锁定表

### CALL

- 出处：`Advanced-Data Manipulation 1.pdf`，第 9 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Introduction to SQL Subqueries
> A subquery (also called an inner query or nested query) is a SQL query nested inside another SQL
> query. Subqueries allow you to perform complex operations by breaking them down into smaller, more
> manageable parts.
> Basic Types of Subqueries
> 1. Single-Row Subqueries
> SELECT * FROM Students
> WHERE age = (SELECT MAX(age) FROM Students);
> Return only one row of results
> 2. Multiple-Row Subqueries
> SELECT * FROM Courses
> WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90);
> Return multiple rows of results

**中文翻译**

> SQL 组织中的子查询简介 SQL 子查询简介 子查询（也称为内部查询或嵌套查询）是嵌套在另一个 SQL 查询中的 SQL 查询。子查询允许您将复杂的操作分解为更小、更易于管理的部分，从而执行这些操作。子查询的基本类型 1. 单行子查询 SELECT * FROM Students WHERE age = (SELECT MAX(age) FROM Students); 仅返回一行结果 2. 多行子查询 SELECT * FROM Courses WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90); 返回多行结果

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### LOCK TABLE

- 出处：`Data Manipulation Language.pdf`，第 8 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 8
> DML is short name of Data Manipulation Language
> which deals with data manipulation and includes
> most common SQL statements such INSERT,
> UPDATE, DELETE, etc., and it is used to store,
> modify, retrieve, delete and update data in a
> database.
> • INSERT - insert data into a table
> • UPDATE - updates existing data within a table
> • DELETE - Delete all records from a database table
> • MERGE - UPSERT operation (insert or update)
> • CALL - call a PL/SQL or Java subprogram
> • EXPLAIN PLAN - interpretation of the data access
> path
> • LOCK TABLE - concurrency Control
> DML commands
> UPDATE
> INSERT
> DELETE
> MERGE
> CALL
> EXPLAIN PLAN
> LOCK TABLE

**中文翻译**

> DML - 数据操作语言 8 DML 是数据操作语言的简称，它处理数据操作，包括 most common SQL statements such INSERT, UPDATE, DELETE, etc., and it is used to store, modify, retrieve, delete and update data in a 数据库。 • INSERT - 将数据插入表中 • UPDATE - 更新表中的现有数据 • DELETE - 删除数据库表中的所有记录 • MERGE - UPSERT operation (insert or update) • CALL - 调用 PL/SQL 或 Java 子程序 • EXPLAIN PLAN - 解释数据访问 path • LOCK TABLE - 并发控制 DML 命令 UPDATE INSERT DELETE MERGE CALL EXPLAIN计划锁定表

### EXPLAIN PLAN

- 出处：`Data Manipulation Language.pdf`，第 8 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 8
> DML is short name of Data Manipulation Language
> which deals with data manipulation and includes
> most common SQL statements such INSERT,
> UPDATE, DELETE, etc., and it is used to store,
> modify, retrieve, delete and update data in a
> database.
> • INSERT - insert data into a table
> • UPDATE - updates existing data within a table
> • DELETE - Delete all records from a database table
> • MERGE - UPSERT operation (insert or update)
> • CALL - call a PL/SQL or Java subprogram
> • EXPLAIN PLAN - interpretation of the data access
> path
> • LOCK TABLE - concurrency Control
> DML commands
> UPDATE
> INSERT
> DELETE
> MERGE
> CALL
> EXPLAIN PLAN
> LOCK TABLE

**中文翻译**

> DML - 数据操作语言 8 DML 是数据操作语言的简称，它处理数据操作，包括 most common SQL statements such INSERT, UPDATE, DELETE, etc., and it is used to store, modify, retrieve, delete and update data in a 数据库。 • INSERT - 将数据插入表中 • UPDATE - 更新表中的现有数据 • DELETE - 删除数据库表中的所有记录 • MERGE - UPSERT operation (insert or update) • CALL - 调用 PL/SQL 或 Java 子程序 • EXPLAIN PLAN - 解释数据访问 path • LOCK TABLE - 并发控制 DML 命令 UPDATE INSERT DELETE MERGE CALL EXPLAIN计划锁定表

## 4. DQL — 查询子句结构

### SELECT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT *
FROM Chinook.PlaylistTrack
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 4 页（完整知识点块）

**课件原文**

> SELECT statement revision

**中文翻译**

> SELECT 语句修订

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 31 题（题干选项 + 正确答案）

**题目（英文原文）**

> 31. Given: Students (id, name, age). Which query finds students aged 18-25?
> A) SELECT * FROM Students WHERE age = 18 AND age = 25
> B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25
> C) SELECT * FROM Students WHERE age >= 18 OR age <= 25
> D) SELECT * FROM Students WHERE age IN (18, 25)

**题目（中文翻译）**

> 31. 给定：学生（id、姓名、年龄）。哪个查询找到 18-25 岁的学生？ A) SELECT * FROM Students WHERE age = 18 AND age = 25 B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25 C) SELECT * FROM Students WHERE age >= 18 OR age <= 25 D) SELECT * FROM Students WHERE age IN (18, 25)

**正确答案**：B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25

### FROM

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT *
FROM Chinook.PlaylistTrack
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 8 题（题干选项 + 正确答案）

**题目（英文原文）**

> 8. Which database feature creates an optimized access path to quickly retrieve specific records from large tables?
> A) View
> B) Index
> C) Stored Procedure
> D) Foreign Key

**题目（中文翻译）**

> 8. 哪个数据库功能创建了优化的访问路径以从大型表中快速检索特定记录？ A) 查看 B) Index C) 存储过程 D) Foreign Key

**正确答案**：B) Index

### WHERE

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks
FROM PlaylistTrack
WHERE PlaylistId %2 != 0
GROUP BY PlaylistId
HAVING Nb_Tracks < 50
ORDER BY Nb_Tracks DESC
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 7 页（完整知识点块）

**课件原文**

> DQL (Data Query Language)
> Organization 组
> 织
> Example: (SQL)
> SELECT * FROM Employees WHERE age > 30;
> Used for querying and retrieving data.
> SELECT: Retrieves data based on conditions.

**中文翻译**

> DQL（数据查询语言）组织 示例：(SQL) SELECT * FROM Employees WHERE age > 30; 用于查询和检索数据。 SELECT：根据条件检索数据。

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 31 题（题干选项 + 正确答案）

**题目（英文原文）**

> 31. Given: Students (id, name, age). Which query finds students aged 18-25?
> A) SELECT * FROM Students WHERE age = 18 AND age = 25
> B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25
> C) SELECT * FROM Students WHERE age >= 18 OR age <= 25
> D) SELECT * FROM Students WHERE age IN (18, 25)

**题目（中文翻译）**

> 31. 给定：学生（id、姓名、年龄）。哪个查询找到 18-25 岁的学生？ A) SELECT * FROM Students WHERE age = 18 AND age = 25 B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25 C) SELECT * FROM Students WHERE age >= 18 OR age <= 25 D) SELECT * FROM Students WHERE age IN (18, 25)

**正确答案**：B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25

### GROUP BY

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`Session 7 with Solutions.pdf`，第 20 页（完整知识点块）

**课件原文**

> Operations with SQL:
> WHERE
> and
>  HAVING
> clauses
> When working with SQL queries that involve
> grouping data using the GROUP BY clause, it's
> important to understand the difference between
> the WHERE and HAVING clauses.
> WHERE Clause:
> The WHERE clause is used to filter individual
> rows in a table before the grouping
> HAVING Clause:
> The HAVING clause is used to filter the results
> after the GROUP BY clause has grouped the
> data. It filters the grouped results based on
> aggregate functions like SUM, COUNT, AVG,
> etc.
> Use HAVING instead of
> WHERE after GROUP BY

**中文翻译**

> SQL 操作： WHERE and HAVING clauses 在处理涉及 grouping data using the GROUP BY clause, it's 的 SQL 查询时，了解 WHERE 和 HAVING 子句之间的区别非常重要。 WHERE 子句：WHERE 子句用于在分组之前过滤表中的各个行 HAVING 子句：HAVING 子句用于在 GROUP BY 子句对数据进行分组后过滤结果。它根据 aggregate functions like SUM, COUNT, AVG, 等过滤分组结果。在 GROUP BY 之后使用 HAVING 而不是 WHERE

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 2:
-- Problem 1 Solution
SELECT student_code, full_name, final_grade
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND final_grade > (SELECT AVG(final_grade) FROM Course_Assignments);
-- Problem 2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id NOT IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Problem 3 Solution
SELECT employee_code, full_name, monthly_salary
FROM Instructors
WHERE monthly_salary > (SELECT AVG(monthly_salary) FROM Instructors);
-- Problem 4 Solution
SELECT current_level, COUNT(*) as student_count
FROM Students
GROUP BY current_level
HAVING COUNT(*) > (SELECT AVG(level_count) FROM
(SELECT COUNT(*) as level_count FROM Students GROUP BY current_level) as levels);
-- Problem 5 Solution
SELECT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate < (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Problem 6 Solution
SELECT DISTINCT s.full_name
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.course_id IN (
SELECT course_id FROM Courses
WHERE fee_amount > (SELECT AVG(fee_amount) FROM Courses …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 27 题（题干选项 + 正确答案）

**题目（英文原文）**

> 27. Which SQL clause is used to sort query results?
> A) GROUP BY
> B) ORDER BY
> C) SORT BY
> D) ARRANGE BY

**题目（中文翻译）**

> 27. 哪个SQL子句用于对查询结果进行排序？ A) GROUP BY B) ORDER BY C) 排序依据 D) 排列依据

**正确答案**：B) ORDER BY

### HAVING

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) as Nb_Playlist
FROM PlaylistTrack
GROUP BY PlaylistId
HAVING Nb_Playlist >213
ORDER BY Nb_Playlist DESC
```

- 出处：`Session 11  Practice Guide.pdf`，第 51 页（完整知识点块）

**课件原文**

> Heatmaps
> ▪ A heatmap is a graphical representation of data where the individual
> values contained in a matrix are represented as colors.
> ▪ It is a bit like looking at a data table but instead of having numerical
> values, these are represented with colored shapes – with the size of
> the shape and intensity of the color drawing emphasis.
> ▪ It is really useful to display a global view of numerical data.
> ▪ Can help identify patterns and generate questions for further inquiry

**中文翻译**

> Heatmaps ▪ 热图是数据的图形表示，其中矩阵中包含的各个值以颜色表示。 ▪ 这有点像查看数据表，但不是数字values, these are represented with colored shapes – with the size of，而是颜色绘图重点的形状和强度。 ▪ 显示数字数据的全局视图确实非常有用。 ▪ 可以帮助识别模式并生成进一步询问的问题

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 2:
-- Problem 1 Solution
SELECT student_code, full_name, final_grade
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND final_grade > (SELECT AVG(final_grade) FROM Course_Assignments);
-- Problem 2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id NOT IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Problem 3 Solution
SELECT employee_code, full_name, monthly_salary
FROM Instructors
WHERE monthly_salary > (SELECT AVG(monthly_salary) FROM Instructors);
-- Problem 4 Solution
SELECT current_level, COUNT(*) as student_count
FROM Students
GROUP BY current_level
HAVING COUNT(*) > (SELECT AVG(level_count) FROM
(SELECT COUNT(*) as level_count FROM Students GROUP BY current_level) as levels);
-- Problem 5 Solution
SELECT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate < (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Problem 6 Solution
SELECT DISTINCT s.full_name
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.course_id IN (
SELECT course_id FROM Courses
WHERE fee_amount > (SELECT AVG(fee_amount) FROM Courses …
```

### ORDER BY

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`Session 7 with Solutions.pdf`，第 21 页（完整知识点块）

**课件原文**

> Worked Example: WHERE vs. HAVING
> Example: Using the s7_Practise Db.
> Find the total spent per customer - completed orders only, big spenders only
> SELECT customer_id,
> COUNT(*) AS nb_orders,
> SUM(amount) AS total_spent
> FROM orders
> WHERE status = 'completed' -- filters ROWS (before grouping)
> GROUP BY customer_id
> HAVING SUM(amount) > 500 -- filters GROUPS (after grouping)
> ORDER BY total_spent DESC;
> Result
> customer_id nb_orders total_spent
> 102 2 2000.00
> 108 1 900.00
> 104 2 830.00
> 107 1 620.00
> ▪ WHERE runs first cancelled and refunded orders are removed before
> any grouping.
> ▪ GROUP BY builds one row per customer; COUNT and SUM are
> computed per group.
> ▪ HAVING then keeps only the groups whose total is above 500.
> ▪ If you move SUM(amount) > 500 into the WHERE clause – MySQL
> refuses with Error 1111 “Invalid use of group function”.

**中文翻译**

> 工作示例：WHERE 与 HAVING 示例：使用 s7_Practise Db。查找每个客户的总支出 - 仅已完成的订单，仅大客户 SELECT customer_id, COUNT(*) AS nb_orders, SUM(amount) AS total_spent 来自订单 WHERE status = 'completed' -- filters ROWS (before grouping) GROUP BY customer_id HAVING SUM(amount) > 500 -- filters GROUPS (after grouping) ORDER BY total_spent DESC; Result customer_id nb_orders total_spent 102 2 2000.00 108 1 900.00 104 2 830.00 107 1 620.00 ▪ 在进行任何分组之前，先删除 WHERE 订单并取消退款订单。每组计算 ▪ GROUP BY builds one row per customer; COUNT and SUM are。 ▪ HAVING 仅保留总数超过 500 的组。▪ If you move SUM(amount) > 500 into the WHERE clause – MySQL 拒绝并显示错误 1111“组功能使用无效”。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 27 题（题干选项 + 正确答案）

**题目（英文原文）**

> 27. Which SQL clause is used to sort query results?
> A) GROUP BY
> B) ORDER BY
> C) SORT BY
> D) ARRANGE BY

**题目（中文翻译）**

> 27. 哪个SQL子句用于对查询结果进行排序？ A) GROUP BY B) ORDER BY C) 排序依据 D) 排列依据

**正确答案**：B) ORDER BY

### ASC

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### DESC

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`DDL.pdf`，第 12 页（完整知识点块）

**课件原文**

> DDL commands
> 12
> DDL is short name of Data Definition Language,
> which deals with database schemas and
> descriptions, of how the data should reside in the
> database.
> • CREATE - to create a database and its objects like
> (table, index, views, store procedure, function,
> and triggers)
> • ALTER - alters the structure of the existing
> database
> • DROP - delete objects from the database
> • TRUNCATE - remove all records from a table,
> including all spaces allocated for the records are
> removed
> • COMMENT - add comments to the data
> dictionary
> • RENAME - rename an object
> DDL commands
> DROP
> ALTER
> CREATE
> TRUNCATE
> COMMENT
> RENAME

**中文翻译**

> DDL 命令 12 DDL 是数据定义语言的简称，它处理数据库模式和 descriptions, of how the data should reside in the 数据库。 • CREATE - 创建数据库及其对象（如 (table, index, views, store procedure, function, 和触发器） • ALTER - 更改现有 database 的结构 • DROP - 从数据库 • TRUNCATE - remove all records from a table, 中删除对象，包括为记录分配的所有空间为 removed • COMMENT - 向数据添加注释 dictionary • RENAME - 重命名对象 DDL 命令 DROP ALTER CREATE TRUNCATE COMMENT RENAME

### LIMIT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT movieId, COUNT(rating) AS Nb_ratings
FROM ratings
GROUP BY movieId
ORDER BY Nb_ratings DESC LIMIT 5
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 13 页（完整知识点块）

**课件原文**

> Best practices for sub-queries in SQL
> Organization 组
> 织
> 1. Use JOINs when possible - they're often more efficient
> 2. Limit subquery results - use WHERE clauses to restrict data
> 3. Test subqueries separately - ensure they work before nesting
> 4. Consider performance - correlated subqueries can be slow on large datasets
> Key Points About Subqueries:
> 1.Single-value subqueries: Use with =, >, <, >=, <= when subquery returns one value
> 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values
> 3.Correlated subqueries: Subquery references the outer query - runs once for each row
> 4.Non-correlated subqueries: Independent of outer query - runs once
> 5.EXISTS/NOT EXISTS: Check if subquery returns any rows

**中文翻译**

> SQL 组织组织中子查询的最佳实践 1. 尽可能使用 JOIN - 它们通常更高效 2. 限制子查询结果 - 使用 WHERE 子句来限制数据 3. 单独测试子查询 - 确保它们在嵌套之前工作 4. 考虑性能 - 相关子查询在大型数据集上可能会很慢 关于子查询的要点： 1. 单值子查询：子查询返回时与 =、>、<、>=、<= 一起使用一个值 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values 3.相关子查询：子查询引用外部查询 - 每行运行一次 4.非相关子查询：独立于外部查询 - 运行一次 5.EXISTS/NOT EXISTS：检查子查询是否返回任何行

### AS

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### DISTINCT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Track.GenreId, COUNT(DISTINCT AlbumId) AS NbAlbum
FROM Track
GROUP BY GenreId
ORDER BY NbAlbum DESC
```

- 出处：`Final Project Assignment Instructions.pdf`，第 3 页（完整知识点块）

**课件原文**

> 3 of 4
> Insight Discovery through Visualization:
> Uncover and communicate critical insights by creating a minimum of five (5) distinct,
> high-quality visualizations. Each visualization must address one or more of your
> defined business questions. Visualizations should be clearly titled, properly labeled,
> and visually effective. Use appropriate chart types that best represent the underlying
> data and insight.
> Interactive Dashboard Development:
> Build one or more interactive dashboards that integrate your visualizations. The
> dashboard(s) must include interactive filters (e.g., date range, category, region, etc.)
> that dynamically update all relevant charts. They should have cross-filtering
> functionality, such that selecting data in one visualization filters the others (as
> demonstrated in-class).
> Overall, ensure your analysis, insights, and dashboards are professional, actionable,
> and clearly linked to the business questions you defined. Include brief narrative
> explanations to interpret each key finding.
> Submission Requirements:
> You are expected to submit the following files:
> 1. A Tableau Prep Flow (make sure the extension of the file is .tflx and not just
> .tfl. The .tlfx extension will embe …

**中文翻译**

> 3 of 4 通过可视化发现见解：通过创建至少五 (5) 个不同的高质量可视化来发现和传达关键见解。每个可视化必须解决一个或多个您定义的业务问题。可视化应该有清晰的标题、正确的标签和视觉效果。使用最能代表基础数据和见解的适当图表类型。交互式仪表板开发：构建一个或多个集成可视化的交互式仪表板。 dashboard(s) must include interactive filters (e.g., date range, category, region, etc.) 动态更新所有相关图表。他们应该进行交叉过滤 functionality, such that selecting data in one visualization filters the others (as demonstrated in-class). 总体而言，确保您的分析、见解和仪表板是专业的、可操作的，并且与您定义的业务问题明确相关。包括简短的叙述性解释来解释每个关键发现。提交要求：您需要提交以下文件： 1. Tableau Prep 流程（确保文件的扩展名是 .tflx 而不仅仅是 .tfl。.tlfx 扩展名将嵌入您的数据，而 .tfl 则不会。确保您的 Tableau Prep 流程记录良好、组织有序，并在必要时包含解释清理过程的注释。2. 已清理数据集的副本，采用 .hyper 或 .csv 格式文件 3. A Data Cleaning Report as a PDF file. You can write the report in Word, but 将其作为 PDF 提交，以避免移动或更改您想要的设计。4. A Tableau Workbook (from Tableau Desktop). Make sure the extension of the 文件的扩展名是 .twbx，而 .twb 则不会。该文件将包含您的分析和仪表板。 • 准备一份有关演示文稿的重要要点！演示文稿的 .pptx • 如果需要，您可以在演示期间在 pptx 和 Tableau 之间移动 • 所有团队成员都应准备好演示！ • Submit presentation order (e.g., presenter 1 - name, presenter 2 - name, etc.) • 每个演示文稿的长度应为 12 分钟！导师将为每个演示文稿计时，并告诉您何时还剩 6 分钟、3 分钟以及何时停止！

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 1:
-- Q1 Solution
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
-- Q2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Q3 Solution
SELECT
full_name,
enrollment_date,
(SELECT AVG(enrollment_date) FROM Students) as avg_enrollment_date
FROM Students;
-- Q4 Solution
SELECT DISTINCT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate > (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Q5 Solution
SELECT employee_code, full_name
FROM Instructors
WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);
-- Q6 Solution
SELECT student_code, full_name
FROM Students s
WHERE EXISTS (
SELECT 1
FROM Course_Assignments ca
WHERE ca.student_id = s.student_id
AND ca.final_grade > 85
);
-- Q7 Solution
SELECT course_code, course_name, fee_amount
FROM Courses
WHERE fee_amount = (SELECT MAX(fee_amount) FROM Courses);
-- Q8 Solution
SELECT full_name
FROM Students
WHERE student_id IN (
SELECT stude …
```

### WITH（CTE）

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0
used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */
USE movies
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 6: EXISTS Subquery
> Task: Find students who have at least one course assignment with a final grade above 85.
> Expected Output: Student codes and names of students who have high grades.

**题目（中文翻译）**

> 问题 6：EXISTS 子查询任务：查找至少有一项课程作业且最终成绩高于 85 分的学生。预期输出：学生代码和成绩较高的学生姓名。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 35 题（题干选项 + 正确答案）

**题目（英文原文）**

> 35. Which query finds names starting with 'A'?
> A) SELECT * FROM Students WHERE name = 'A%'
> B) SELECT * FROM Students WHERE name LIKE 'A%'
> C) SELECT * FROM Students WHERE name START WITH 'A'
> D) SELECT * FROM Students WHERE name CONTAINS 'A'

**题目（中文翻译）**

> 35.哪个查询找到以“A”开头的名字？ A) SELECT * FROM Students WHERE name = 'A%' B) SELECT * FROM Students WHERE name LIKE 'A%' C) SELECT * FROM Students WHERE name START WITH 'A' D) SELECT * FROM Students WHERE name CONTAINS 'A'

**正确答案**：B) SELECT * FROM Students WHERE name LIKE 'A%'

### ON

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer
FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`S7_practice_db.sql`（脚本注释，无页码）

**课件原文**

> Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).

**中文翻译**

> 需要 MySQL 8.0 或更高版本（CTE、窗口函数、REGEXP_REPLACE）。

- 出处：`Advanced-Data Manipulation 1.pdf`，第 1 页（完整知识点块）

**课件原文**

> Introduction to
> Advanced-
> Data
> Manipulation 1
> Professors (Visiting):
> Dr. Hareesh (何玄)
> Zhong WeiBing (仲伟冰)

**中文翻译**

> 高级入门-Data手法1 教授（客座）：何玄博士 仲伟冰

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

## 5. 表连接与结果合并

### INNER JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT *
FROM PlaylistTrack
 INNER JOIN Playlist ON PlaylistTrack.PlaylistId = Playlist.PlaylistId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 17 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 17
> MySQL JOINS are used with SELECT
> statement. It is used to retrieve data from
> multiple tables. It is performed whenever
> you need to fetch records from two or more
> tables.
> There are three types of MySQL
> joins:
> 1. MySQL INNER JOIN (or sometimes called
> simple join)
> 2. MySQL LEFT OUTER JOIN (or sometimes
> called LEFT JOIN)
> 3. MySQL RIGHT OUTER JOIN (or
> sometimes called RIGHT JOIN)
> MySQL
> joins
> MySQL RIGHT OUTER JOIN
> MySQL LEFT OUTER JOIN
> MySQL INNER JOIN

**中文翻译**

> DML - 数据操作语言 17 MySQL JOINS 与 SELECT 语句一起使用。它用于从多个表中检索数据。每当您需要从两个或多个表中获取记录时就会执行它。 MySQL 连接共有三种类型： 1. MySQL INNER JOIN (or sometimes called simple join) 2. MySQL LEFT OUTER JOIN (or sometimes called LEFT JOIN) 3. MySQL RIGHT OUTER JOIN (or sometimes called RIGHT JOIN) MySQL joins MySQL RIGHT OUTER JOIN MySQL LEFT OUTER JOIN MySQL INNER JOIN

### LEFT JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer
FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 17 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 17
> MySQL JOINS are used with SELECT
> statement. It is used to retrieve data from
> multiple tables. It is performed whenever
> you need to fetch records from two or more
> tables.
> There are three types of MySQL
> joins:
> 1. MySQL INNER JOIN (or sometimes called
> simple join)
> 2. MySQL LEFT OUTER JOIN (or sometimes
> called LEFT JOIN)
> 3. MySQL RIGHT OUTER JOIN (or
> sometimes called RIGHT JOIN)
> MySQL
> joins
> MySQL RIGHT OUTER JOIN
> MySQL LEFT OUTER JOIN
> MySQL INNER JOIN

**中文翻译**

> DML - 数据操作语言 17 MySQL JOINS 与 SELECT 语句一起使用。它用于从多个表中检索数据。每当您需要从两个或多个表中获取记录时就会执行它。 MySQL 连接共有三种类型： 1. MySQL INNER JOIN (or sometimes called simple join) 2. MySQL LEFT OUTER JOIN (or sometimes called LEFT JOIN) 3. MySQL RIGHT OUTER JOIN (or sometimes called RIGHT JOIN) MySQL joins MySQL RIGHT OUTER JOIN MySQL LEFT OUTER JOIN MySQL INNER JOIN

### RIGHT JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres
 FROM movies AS mv RIGHT JOIN ratings AS rt
 ON mv.movieId = rt.movieId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 17 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 17
> MySQL JOINS are used with SELECT
> statement. It is used to retrieve data from
> multiple tables. It is performed whenever
> you need to fetch records from two or more
> tables.
> There are three types of MySQL
> joins:
> 1. MySQL INNER JOIN (or sometimes called
> simple join)
> 2. MySQL LEFT OUTER JOIN (or sometimes
> called LEFT JOIN)
> 3. MySQL RIGHT OUTER JOIN (or
> sometimes called RIGHT JOIN)
> MySQL
> joins
> MySQL RIGHT OUTER JOIN
> MySQL LEFT OUTER JOIN
> MySQL INNER JOIN

**中文翻译**

> DML - 数据操作语言 17 MySQL JOINS 与 SELECT 语句一起使用。它用于从多个表中检索数据。每当您需要从两个或多个表中获取记录时就会执行它。 MySQL 连接共有三种类型： 1. MySQL INNER JOIN (or sometimes called simple join) 2. MySQL LEFT OUTER JOIN (or sometimes called LEFT JOIN) 3. MySQL RIGHT OUTER JOIN (or sometimes called RIGHT JOIN) MySQL joins MySQL RIGHT OUTER JOIN MySQL LEFT OUTER JOIN MySQL INNER JOIN

### FULL OUTER JOIN

- 出处：`Session 8.pdf`，第 7 页（完整知识点块）

**课件原文**

> SQL JOINs using
> mySQL
> ▪ Inner Joins (the most common)
> ▪ Outer Joins (Left/Right) and their variations
> ▪ Full Joins / Full Outer Joins (simulated in mySQL)
> ▪ Cross Joins (No referential integrity)
> ▪ Self Joins
> ▪ Natural Joins (no guaranteed referential integrity)
> …

**中文翻译**

> 使用 mySQL 的 SQL JOIN ▪ 内联接（最常见） ▪ 外联接（左/右）及其变体 ▪ Full Joins / Full Outer Joins (simulated in mySQL) ▪ 交叉联接（无参照完整性） ▪ 自联接 ▪ 自然联接（不保证参照完整性） …

### CROSS JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT c.CustomerId, c.FirstName, c.LastName, g.name
FROM Customer c
CROSS JOIN Genre g
```

- 出处：`Session 8.pdf`，第 7 页（完整知识点块）

**课件原文**

> SQL JOINs using
> mySQL
> ▪ Inner Joins (the most common)
> ▪ Outer Joins (Left/Right) and their variations
> ▪ Full Joins / Full Outer Joins (simulated in mySQL)
> ▪ Cross Joins (No referential integrity)
> ▪ Self Joins
> ▪ Natural Joins (no guaranteed referential integrity)
> …

**中文翻译**

> 使用 mySQL 的 SQL JOIN ▪ 内联接（最常见） ▪ 外联接（左/右）及其变体 ▪ Full Joins / Full Outer Joins (simulated in mySQL) ▪ 交叉联接（无参照完整性） ▪ 自联接 ▪ 自然联接（不保证参照完整性） …

### NATURAL JOIN

- 出处：`Fundamentals of Information Systems.pdf`，第 29 页（完整知识点块）

**课件原文**

> Data: dispelling myths
> Data can help to fight
> against misconceptions /
> preconceived ideas,
> human errors and biases
> (Humans / people are
> naturally driven by
> intuition, personal
> experiences,…!)

**中文翻译**

> 数据：消除神话数据可以帮助对抗误解/先入为主的想法、人为错误和偏见（人类/人们自然会受到直觉、个人经历的驱动，……！）

### SELF JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0
used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */
USE movies
```

- 出处：`Session 8.pdf`，第 7 页（完整知识点块）

**课件原文**

> SQL JOINs using
> mySQL
> ▪ Inner Joins (the most common)
> ▪ Outer Joins (Left/Right) and their variations
> ▪ Full Joins / Full Outer Joins (simulated in mySQL)
> ▪ Cross Joins (No referential integrity)
> ▪ Self Joins
> ▪ Natural Joins (no guaranteed referential integrity)
> …

**中文翻译**

> 使用 mySQL 的 SQL JOIN ▪ 内联接（最常见） ▪ 外联接（左/右）及其变体 ▪ Full Joins / Full Outer Joins (simulated in mySQL) ▪ 交叉联接（无参照完整性） ▪ 自联接 ▪ 自然联接（不保证参照完整性） …

### JOIN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer
FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：场景说明）

**原文**

> Problem Statement: Sino-French International Education Center
> Scenario:
> The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course.
> Table creation and sample data insert SQL script is here:
> Subquery practice questions (to be solved without using JOINs):

**中文翻译**

> 问题陈述：中法国际教育中心场景：The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course. 表创建和示例数据插入 SQL 脚本在这里：子查询练习题（不使用 JOIN 解决）：

### USING

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Again here, your query first performs a JOIN to form a table
then retrieves the data you have asked for in the SELECT clause
Did you notice that you can shortern the query by using aliases?*/
SELECT * FROM Playlist
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 28 页（完整知识点块）

**课件原文**

> 28
> Queries:
> Create Database License_project;
> use License_project;
> CREATE TABLE applicant_details (
> citizen_id int(10),
> applicant_name varchar(50),
> phone_number int(10),
> age int(3),
> PRIMARY KEY (citizen_id) );
> CREATE TABLE license_list (
> citizen_id int(10),
> applicant_name varchar(50),
> license_number int(10),
> PRIMARY KEY (license_number),
> FOREIGN KEY (citizen_id)
> REFERENCES applicant_details
> (citizen_id));
> Step 3: Create table using SQL
> applicant_details
> citizen_id
> applicant_name
> phone_number
> age
> license_list
> citizen_id
> applicant_name
> license_numberForeign key

**中文翻译**

> 28 查询：Create Database License_project; 使用 License_project； CREATE TABLE applicant_details ( citizen_id int(10), applicant_name varchar(50), phone_number int(10), age int(3), PRIMARY KEY (citizen_id) ); CREATE TABLE license_list ( citizen_id int(10), applicant_name varchar(50), license_number int(10), PRIMARY KEY (license_number), FOREIGN KEY (citizen_id) REFERENCES applicant_details (citizen_id)); 步骤 3：使用 SQL 创建表 applicant_details citizen_id applicant_name phone_number age license_list citizen_id applicant_name 许可证_编号外键

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：场景说明）

**原文**

> Problem Statement: Sino-French International Education Center
> Scenario:
> The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course.
> Table creation and sample data insert SQL script is here:
> Subquery practice questions (to be solved without using JOINs):

**中文翻译**

> 问题陈述：中法国际教育中心场景：The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course. 表创建和示例数据插入 SQL 脚本在这里：子查询练习题（不使用 JOIN 解决）：

- 出处：`Question_with_Answers-2025mid_term_SET_B(updated).docx`，第 6 题（题干选项 + 正确答案）

**题目（英文原文）**

> 6. The ETL process is primarily used for:

**题目（中文翻译）**

> 6. ETL流程主要用于：

**正确答案**：B) Data warehousing

### UNION

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 16 页（完整知识点块）

**课件原文**

> Introduction to Combining Data in SQL
> Organization 组
> 织
> What is Combining Data?
> Definition: Combining data refers to the process of
> retrieving and merging data from multiple tables or
> sources within a relational database.
> Key Operations:
> Joins: Connect rows from two or more tables based on
> a related column. Common types include:
> UNION and UNION ALL: Combine results from two or
> more SELECT statements, where UNION removes
> duplicates and UNION ALL retains them.

**中文翻译**

> SQL 组织中组合数据简介 什么是组合数据？定义：组合数据是指从关系数据库中的多个表或源检索和合并数据的过程。关键操作： 连接：根据相关列连接两个或多个表中的行。常见类型包括： UNION 和 UNION ALL：合并两个或 more SELECT statements, where UNION removes 重复项的结果，UNION ALL 保留它们。

### UNION ALL

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 16 页（完整知识点块）

**课件原文**

> Introduction to Combining Data in SQL
> Organization 组
> 织
> What is Combining Data?
> Definition: Combining data refers to the process of
> retrieving and merging data from multiple tables or
> sources within a relational database.
> Key Operations:
> Joins: Connect rows from two or more tables based on
> a related column. Common types include:
> UNION and UNION ALL: Combine results from two or
> more SELECT statements, where UNION removes
> duplicates and UNION ALL retains them.

**中文翻译**

> SQL 组织中组合数据简介 什么是组合数据？定义：组合数据是指从关系数据库中的多个表或源检索和合并数据的过程。关键操作： 连接：根据相关列连接两个或多个表中的行。常见类型包括： UNION 和 UNION ALL：合并两个或 more SELECT statements, where UNION removes 重复项的结果，UNION ALL 保留它们。

## 6. 条件、比较与逻辑运算符

### = 等于

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer
FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 9 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Introduction to SQL Subqueries
> A subquery (also called an inner query or nested query) is a SQL query nested inside another SQL
> query. Subqueries allow you to perform complex operations by breaking them down into smaller, more
> manageable parts.
> Basic Types of Subqueries
> 1. Single-Row Subqueries
> SELECT * FROM Students
> WHERE age = (SELECT MAX(age) FROM Students);
> Return only one row of results
> 2. Multiple-Row Subqueries
> SELECT * FROM Courses
> WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90);
> Return multiple rows of results

**中文翻译**

> SQL 组织中的子查询简介 SQL 子查询简介 子查询（也称为内部查询或嵌套查询）是嵌套在另一个 SQL 查询中的 SQL 查询。子查询允许您将复杂的操作分解为更小、更易于管理的部分，从而执行这些操作。子查询的基本类型 1. 单行子查询 SELECT * FROM Students WHERE age = (SELECT MAX(age) FROM Students); 仅返回一行结果 2. 多行子查询 SELECT * FROM Courses WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90); 返回多行结果

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 10: Triple Nested Subquery
> Task: Find the student who achieved the highest final grade across all courses.
> Expected Output: Student name and their highest grade.

**题目（中文翻译）**

> 问题 10：三重嵌套子查询 任务：查找所有课程中最终成绩最高的学生。预期输出：学生姓名及其最高成绩。

**参考答案**（SQL 原样）

```sql
SELECT full_name
FROM Students
WHERE student_id = (
SELECT student_id
FROM Course_Assignments
WHERE final_grade = (SELECT MAX(final_grade) FROM Course_Assignments)
);
10 business problems that require problem decomposition first and then nested subqueries
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 31 题（题干选项 + 正确答案）

**题目（英文原文）**

> 31. Given: Students (id, name, age). Which query finds students aged 18-25?
> A) SELECT * FROM Students WHERE age = 18 AND age = 25
> B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25
> C) SELECT * FROM Students WHERE age >= 18 OR age <= 25
> D) SELECT * FROM Students WHERE age IN (18, 25)

**题目（中文翻译）**

> 31. 给定：学生（id、姓名、年龄）。哪个查询找到 18-25 岁的学生？ A) SELECT * FROM Students WHERE age = 18 AND age = 25 B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25 C) SELECT * FROM Students WHERE age >= 18 OR age <= 25 D) SELECT * FROM Students WHERE age IN (18, 25)

**正确答案**：B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25

### <> / != 不等于

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks
FROM PlaylistTrack
WHERE PlaylistId %2 != 0
GROUP BY PlaylistId
HAVING Nb_Tracks < 50
ORDER BY Nb_Tracks DESC
```

- 出处：`Data Query Language with SQL.pdf`，第 12 页（完整知识点块）

**课件原文**

> SELECT statement (with WHERE clause )
> 12
> DescriptionOperator
> Equal=
> Greater than>
> Less than<
> Greater than or equal>=
> Less than or equal<=
> Not equal. Note: In some versions of SQL this operator may be
> written as !=
> <>
> Between a certain rangeBETWEEN
> Search for a patternLIKE
> To specify multiple possible values for a columnIN

**中文翻译**

> SELECT statement (with WHERE clause ) 12 DescriptionOperator 等于=大于>小于<大于等于>=小于等于<=不等于。注意：在某些版本的 SQL 中，此运算符可能会写为 != <> 在某个范围之间 BETWEEN 搜索模式LIKE 为列指定多个可能的值IN

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 39 题（题干选项 + 正确答案）

**题目（英文原文）**

> 39. Which operator checks for NULL values?
> A) =
> B) !=
> C) IS NULL
> D) <>

**题目（中文翻译）**

> 39. 哪个运算符检查 NULL 值？ A) = B) != C) IS NULL D) <>

**正确答案**：C) IS NULL

### AND

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks
FROM PlaylistTrack
GROUP BY PlaylistId
HAVING PlaylistId %2 != 0 AND Nb_Tracks < 50
ORDER BY Nb_Tracks DESC
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### OR

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`S7_practice_db.sql`（脚本注释，无页码）

**课件原文**

> Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).

**中文翻译**

> 需要 MySQL 8.0 或更高版本（CTE、窗口函数、REGEXP_REPLACE）。

- 出处：`Advanced-Data Manipulation 1.pdf`，第 1 页（完整知识点块）

**课件原文**

> Introduction to
> Advanced-
> Data
> Manipulation 1
> Professors (Visiting):
> Dr. Hareesh (何玄)
> Zhong WeiBing (仲伟冰)

**中文翻译**

> 高级入门-Data手法1 教授（客座）：何玄博士 仲伟冰

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 4: Correlated Subquery
> Task: Find students who have above-average attendance rates in their courses.
> Expected Output: Student names and their attendance rates that are higher than the average attendance rate.

**题目（中文翻译）**

> 问题 4：相关子查询 任务：查找课程出勤率高于平均水平的学生。预期输出：学生姓名及其出勤率高于平均出勤率。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### NOT

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Again here, your query first performs a JOIN to form a table
then retrieves the data you have asked for in the SELECT clause
Did you notice that you can shortern the query by using aliases?*/
SELECT * FROM Playlist
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 9 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Introduction to SQL Subqueries
> A subquery (also called an inner query or nested query) is a SQL query nested inside another SQL
> query. Subqueries allow you to perform complex operations by breaking them down into smaller, more
> manageable parts.
> Basic Types of Subqueries
> 1. Single-Row Subqueries
> SELECT * FROM Students
> WHERE age = (SELECT MAX(age) FROM Students);
> Return only one row of results
> 2. Multiple-Row Subqueries
> SELECT * FROM Courses
> WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90);
> Return multiple rows of results

**中文翻译**

> SQL 组织中的子查询简介 SQL 子查询简介 子查询（也称为内部查询或嵌套查询）是嵌套在另一个 SQL 查询中的 SQL 查询。子查询允许您将复杂的操作分解为更小、更易于管理的部分，从而执行这些操作。子查询的基本类型 1. 单行子查询 SELECT * FROM Students WHERE age = (SELECT MAX(age) FROM Students); 仅返回一行结果 2. 多行子查询 SELECT * FROM Courses WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90); 返回多行结果

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 5: NOT IN Subquery
> Task: Find instructors who are not currently assigned to teach any courses.
> Expected Output: Instructor names and employee codes who have no course assignments.

**题目（中文翻译）**

> 问题 5：NOT IN 子查询 任务：查找当前未分配教授任何课程的教师。预期输出：没有课程作业的教师姓名和员工代码。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 3 题（题干选项 + 正确答案）

**题目（英文原文）**

> 3. Which of the following is NOT a disadvantage of file-based systems?
> A) Data redundancy
> B) Data inconsistency
> C) Easy data sharing
> D) Data isolation

**题目（中文翻译）**

> 3. 以下哪一项不是基于文件的系统的缺点？ A) 数据冗余 B) 数据不一致 C) 轻松数据共享 D) 数据隔离

**正确答案**：C) Easy data sharing

### IN

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT *
FROM Chinook.PlaylistTrack
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 1 页（完整知识点块）

**课件原文**

> Introduction to
> Advanced-
> Data
> Manipulation 1
> Professors (Visiting):
> Dr. Hareesh (何玄)
> Zhong WeiBing (仲伟冰)

**中文翻译**

> 高级入门-Data手法1 教授（客座）：何玄博士 仲伟冰

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### NOT IN

- 出处：`Advanced-Data Manipulation 1.pdf`，第 13 页（完整知识点块）

**课件原文**

> Best practices for sub-queries in SQL
> Organization 组
> 织
> 1. Use JOINs when possible - they're often more efficient
> 2. Limit subquery results - use WHERE clauses to restrict data
> 3. Test subqueries separately - ensure they work before nesting
> 4. Consider performance - correlated subqueries can be slow on large datasets
> Key Points About Subqueries:
> 1.Single-value subqueries: Use with =, >, <, >=, <= when subquery returns one value
> 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values
> 3.Correlated subqueries: Subquery references the outer query - runs once for each row
> 4.Non-correlated subqueries: Independent of outer query - runs once
> 5.EXISTS/NOT EXISTS: Check if subquery returns any rows

**中文翻译**

> SQL 组织组织中子查询的最佳实践 1. 尽可能使用 JOIN - 它们通常更高效 2. 限制子查询结果 - 使用 WHERE 子句来限制数据 3. 单独测试子查询 - 确保它们在嵌套之前工作 4. 考虑性能 - 相关子查询在大型数据集上可能会很慢 关于子查询的要点： 1. 单值子查询：子查询返回时与 =、>、<、>=、<= 一起使用一个值 2.Multi-value subqueries: Use with IN, NOT IN when subquery returns multiple values 3.相关子查询：子查询引用外部查询 - 每行运行一次 4.非相关子查询：独立于外部查询 - 运行一次 5.EXISTS/NOT EXISTS：检查子查询是否返回任何行

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 5: NOT IN Subquery
> Task: Find instructors who are not currently assigned to teach any courses.
> Expected Output: Instructor names and employee codes who have no course assignments.

**题目（中文翻译）**

> 问题 5：NOT IN 子查询 任务：查找当前未分配教授任何课程的教师。预期输出：没有课程作业的教师姓名和员工代码。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

### BETWEEN

- 出处：`Advanced-Data Manipulation 1.pdf`，第 18 页（完整知识点块）

**课件原文**

> Foreign key
> 18
> The FOREIGN KEY constraint is used to prevent actions
> that would destroy links between tables. A FOREIGN KEY
> is a field (or collection of fields) in one table, that refers
> to the PRIMARY KEY in another table. The table with the
> foreign key is called the child table, and the table with
> the primary key is called the referenced or parent table.
> Here in the license example, the phone is the foreign
> keys in the Applicant details table which is the primary
> key of Traffic violation.
> Syntax:
> CREATE TABLE license_data (
> ID int(10),
> name_ varchar(50),
> age int(10),
> city varchar(50),
> eligible varchar(30),
> phone int(10),
> PRIMARY KEY (ID),
> FOREIGN KEY (phone) REFERENCES traffic_voilation
> (phone));
> Traffic violation
> name
> ID
> phone
> Applicant details
> ID
> Name
> phone
> board
> destination
> ER diagram
> Applicant
> details
> IDName
> Phone
> number Age
> Traffic violationLicense approval
> IDName
> Phone
> number

**中文翻译**

> 外键 18 FOREIGN KEY 约束用于防止破坏表之间链接的操作。另一个表中主键的外键 is a field (or collection of fields) in one table, that refers。主键为 foreign key is called the child table, and the table with 的表称为引用表或父表。 Here in the license example, the phone is the foreign 是申请人详细信息表中的键，该表是交通违规的主键。语法：CREATE TABLE license_data ( ID int(10), name_ varchar(50), age int(10), city varchar(50), eligible varchar(30), phone int(10), PRIMARY KEY (ID), FOREIGN KEY (phone) REFERENCES traffic_voilation（电话））；交通违规 name ID phone 申请人详情 ID Name phone board destination ER 图 Applicant details IDName Phone 号码 年龄 交通违规许可证审批 IDName Phone number

- 出处：`1. Class excercise question SELECT with WHERE.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 5. Find students enrolled in March 2024
> 16. Find students who are NOT Chinese nationals
> 17. Show courses with exactly 60 course hours
> 18. List instructors whose names contain 'Wang'
> 19. Find students born in the 1990s
> 20. Show courses that cost between 2500 and 4000 RMB
> 21. Find students with missing WeChat ID (NULL values)
> 22. List instructors with salary not equal to 25000
> 23. Show students enrolled on weekends (Saturday or Sunday)
> 24. Find courses with 'Intermediate' in the name AND B1 level
> 25. List students who are either French OR at C1 level
> Advanced Questions (26-35)
> 26. Find students with Chinese nationality born in May
> 27. Show courses starting in March with capacity over 15 students
> 28. List instructors hired in the last quarter of 2023
> 29. Find students whose phone numbers start with '+86-138'
> 30. Show courses that are A1 level AND active AND cost less than 3000
> 31. Find students born on weekdays (Monday to Friday)
> 32. Show courses with odd-numbered capacity
> 33. List instructors with salary ending in '000'
> 34. Find students with ID numbers exactly 18 characters long
> 35. Show courses that don't have 'Beginner' in the name

**题目（中文翻译）**

> 5. 查找 2024 年 3 月入学的学生 16. 查找非中国公民的学生 17. 显示正好 60 学时的课程 18. 列出姓名中包含“Wang”的讲师 19. 查找 1990 年代出生的学生 20. 显示费用在 2500 到 4000 人民币之间的课程 21. Find students with missing WeChat ID (NULL values) 22. 列出工资不等于 25000 的讲师 23.显示周末（周六或周日）注册的学生 24. 查找名称中带有“Intermediate”且 B1 级别的课程 25. 列出法语或 C1 级别的学生 高级问题 (26-35) 26. 查找 5 月出生的中国籍学生 27. 显示 3 月份开始且容量超过 15 名学生的课程 28. 列出 2023 年最后一个季度聘用的讲师 29. 查找电话号码以'+86-138' 30. 显示 A1 级别且有效且费用低于 3000 的课程 31. 查找工作日（周一至周五）出生的学生 32. 显示奇数容量的课程 33. 列出薪资以 '000' 结尾的教师 34. 查找 ID 号恰好为 18 个字符长的学生 35. 显示名称中不包含“初学者”的课程

**参考答案**（SQL 原样）

```sql
SELECT full_name, enrollment_date
FROM Students
WHERE enrollment_date BETWEEN '2024-03-01' AND '2024-03-31';
DIY Questions
SQL SELECT & WHERE Practice Questions
Basic Questions (1-15)
Find all Chinese students
Show names and contact info of female students
Find courses with fees more than 3000 RMB
List French instructors with salary above 20000
Find students enrolled in March 2024
Find all active courses starting in March 2024
Show students at B1 level or higher
List instructors hired in 2023
Find courses with capacity between 10 and 20 students
Show Chinese students born after 2000
Find students whose names start with 'Li'
List courses that are either A1 level or have fees less than 3000
Show inactive instructors or those with salary below 20000
Find students with WeChat ID containing '88'
List courses ending before July 2024
Intermediate Questions (16-25)
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 31 题（题干选项 + 正确答案）

**题目（英文原文）**

> 31. Given: Students (id, name, age). Which query finds students aged 18-25?
> A) SELECT * FROM Students WHERE age = 18 AND age = 25
> B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25
> C) SELECT * FROM Students WHERE age >= 18 OR age <= 25
> D) SELECT * FROM Students WHERE age IN (18, 25)

**题目（中文翻译）**

> 31. 给定：学生（id、姓名、年龄）。哪个查询找到 18-25 岁的学生？ A) SELECT * FROM Students WHERE age = 18 AND age = 25 B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25 C) SELECT * FROM Students WHERE age >= 18 OR age <= 25 D) SELECT * FROM Students WHERE age IN (18, 25)

**正确答案**：B) SELECT * FROM Students WHERE age BETWEEN 18 AND 25

### LIKE

- 出处：`DDL.pdf`，第 12 页（完整知识点块）

**课件原文**

> DDL commands
> 12
> DDL is short name of Data Definition Language,
> which deals with database schemas and
> descriptions, of how the data should reside in the
> database.
> • CREATE - to create a database and its objects like
> (table, index, views, store procedure, function,
> and triggers)
> • ALTER - alters the structure of the existing
> database
> • DROP - delete objects from the database
> • TRUNCATE - remove all records from a table,
> including all spaces allocated for the records are
> removed
> • COMMENT - add comments to the data
> dictionary
> • RENAME - rename an object
> DDL commands
> DROP
> ALTER
> CREATE
> TRUNCATE
> COMMENT
> RENAME

**中文翻译**

> DDL 命令 12 DDL 是数据定义语言的简称，它处理数据库模式和 descriptions, of how the data should reside in the 数据库。 • CREATE - 创建数据库及其对象（如 (table, index, views, store procedure, function, 和触发器） • ALTER - 更改现有 database 的结构 • DROP - 从数据库 • TRUNCATE - remove all records from a table, 中删除对象，包括为记录分配的所有空间为 removed • COMMENT - 向数据添加注释 dictionary • RENAME - 重命名对象 DDL 命令 DROP ALTER CREATE TRUNCATE COMMENT RENAME

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 35 题（题干选项 + 正确答案）

**题目（英文原文）**

> 35. Which query finds names starting with 'A'?
> A) SELECT * FROM Students WHERE name = 'A%'
> B) SELECT * FROM Students WHERE name LIKE 'A%'
> C) SELECT * FROM Students WHERE name START WITH 'A'
> D) SELECT * FROM Students WHERE name CONTAINS 'A'

**题目（中文翻译）**

> 35.哪个查询找到以“A”开头的名字？ A) SELECT * FROM Students WHERE name = 'A%' B) SELECT * FROM Students WHERE name LIKE 'A%' C) SELECT * FROM Students WHERE name START WITH 'A' D) SELECT * FROM Students WHERE name CONTAINS 'A'

**正确答案**：B) SELECT * FROM Students WHERE name LIKE 'A%'

### IS NULL

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Playlist.Name, Playlist.PlaylistId, PlaylistTrack.TrackId
FROM Playlist
LEFT JOIN PlaylistTrack
ON Playlist.PlaylistId = PlaylistTrack.PlaylistId
WHERE PlaylistTrack.TrackId IS NULL
```

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 39 题（题干选项 + 正确答案）

**题目（英文原文）**

> 39. Which operator checks for NULL values?
> A) =
> B) !=
> C) IS NULL
> D) <>

**题目（中文翻译）**

> 39. 哪个运算符检查 NULL 值？ A) = B) != C) IS NULL D) <>

**正确答案**：C) IS NULL

### IS NOT NULL

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 1:
-- Q1 Solution
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
-- Q2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Q3 Solution
SELECT
full_name,
enrollment_date,
(SELECT AVG(enrollment_date) FROM Students) as avg_enrollment_date
FROM Students;
-- Q4 Solution
SELECT DISTINCT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate > (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Q5 Solution
SELECT employee_code, full_name
FROM Instructors
WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);
-- Q6 Solution
SELECT student_code, full_name
FROM Students s
WHERE EXISTS (
SELECT 1
FROM Course_Assignments ca
WHERE ca.student_id = s.student_id
AND ca.final_grade > 85
);
-- Q7 Solution
SELECT course_code, course_name, fee_amount
FROM Courses
WHERE fee_amount = (SELECT MAX(fee_amount) FROM Courses);
-- Q8 Solution
SELECT full_name
FROM Students
WHERE student_id IN (
SELECT stude …
```

### EXISTS

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 10 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Subquery Operators
> IN: Checks if a value matches any value in a list
> EXISTS: Tests for the existence of rows
> ANY/SOME: Compares a value to any value in a list
> ALL: Compares a value to all values in a list

**中文翻译**

> SQL 组织中子查询简介 子查询运算符 IN：检查某个值是否与列表中的任何值匹配 EXISTS：测试行是否存在 ANY/SOME：将某个值与列表中的任意值进行比较 ALL：将某个值与列表中的所有值进行比较

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 6: EXISTS Subquery
> Task: Find students who have at least one course assignment with a final grade above 85.
> Expected Output: Student codes and names of students who have high grades.

**题目（中文翻译）**

> 问题 6：EXISTS 子查询任务：查找至少有一项课程作业且最终成绩高于 85 分的学生。预期输出：学生代码和成绩较高的学生姓名。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

### ANY

- 出处：`Advanced-Data Manipulation 1.pdf`，第 10 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Subquery Operators
> IN: Checks if a value matches any value in a list
> EXISTS: Tests for the existence of rows
> ANY/SOME: Compares a value to any value in a list
> ALL: Compares a value to all values in a list

**中文翻译**

> SQL 组织中子查询简介 子查询运算符 IN：检查某个值是否与列表中的任何值匹配 EXISTS：测试行是否存在 ANY/SOME：将某个值与列表中的任意值进行比较 ALL：将某个值与列表中的所有值进行比较

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 5: NOT IN Subquery
> Task: Find instructors who are not currently assigned to teach any courses.
> Expected Output: Instructor names and employee codes who have no course assignments.

**题目（中文翻译）**

> 问题 5：NOT IN 子查询 任务：查找当前未分配教授任何课程的教师。预期输出：没有课程作业的教师姓名和员工代码。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 15 题（题干选项 + 正确答案）

**题目（英文原文）**

> 15. Which relationship indicates one record in Table A relates to many records in Table B?
> A) 1:1
> B) 1:M
> C) M:1
> D) M:M

**题目（中文翻译）**

> 15. 哪种关系表明表 A 中的一条记录与表 B 中的多条记录相关？ A) 1:1 B) 1:M C) M:1 D) M:M

**正确答案**：B) 1:M

### SOME

- 出处：`Advanced-Data Manipulation 1.pdf`，第 10 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Subquery Operators
> IN: Checks if a value matches any value in a list
> EXISTS: Tests for the existence of rows
> ANY/SOME: Compares a value to any value in a list
> ALL: Compares a value to all values in a list

**中文翻译**

> SQL 组织中子查询简介 子查询运算符 IN：检查某个值是否与列表中的任何值匹配 EXISTS：测试行是否存在 ANY/SOME：将某个值与列表中的任意值进行比较 ALL：将某个值与列表中的所有值进行比较

### ALL

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 3 页（完整知识点块）

**课件原文**

> Technology stack (major)
> 3
> MySQL Database platform
> For Relational database management
> MySQL 8.0.25
>  MySQL Workbench 8.0.26
> Step 1 & 2: Installations of
> MySQL & MySQL Workbench

**中文翻译**

> 技术栈（主要） 3 MySQL 关系数据库管理数据库平台 MySQL 8.0.25 MySQL Workbench 8.0.26 步骤 1 和 2：安装 MySQL 和 MySQL Workbench

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 2: IN Subquery
> Task: Find all courses that have students enrolled in them.
> Expected Output: Course codes and names of courses that have at least one student assignment.

**题目（中文翻译）**

> 问题 2：IN 子查询 任务：查找所有有学生注册的课程。预期输出：至少有一项学生作业的课程代码和课程名称。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### DIV

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

### MOD / %

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Tracks
FROM PlaylistTrack
WHERE PlaylistId %2 != 0
GROUP BY PlaylistId
HAVING Nb_Tracks < 50
ORDER BY Nb_Tracks DESC
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 24 题（题干选项 + 正确答案）

**题目（英文原文）**

> 24. The SQL command to add a new column to an existing table is:
> A) ADD COLUMN
> B) MODIFY TABLE
> C) ALTER TABLE
> D) UPDATE TABLE

**题目（中文翻译）**

> 24. 向现有表添加新列的 SQL 命令为： A) ADD COLUMN B) MODIFY TABLE C) ALTER TABLE D) UPDATE TABLE

**正确答案**：C) ALTER TABLE

## 7. 子查询概念与写法

### 单行子查询

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT MAX(rating) AS Max_Rating
 FROM ratings
 WHERE movieId = 160
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 9 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Introduction to SQL Subqueries
> A subquery (also called an inner query or nested query) is a SQL query nested inside another SQL
> query. Subqueries allow you to perform complex operations by breaking them down into smaller, more
> manageable parts.
> Basic Types of Subqueries
> 1. Single-Row Subqueries
> SELECT * FROM Students
> WHERE age = (SELECT MAX(age) FROM Students);
> Return only one row of results
> 2. Multiple-Row Subqueries
> SELECT * FROM Courses
> WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90);
> Return multiple rows of results

**中文翻译**

> SQL 组织中的子查询简介 SQL 子查询简介 子查询（也称为内部查询或嵌套查询）是嵌套在另一个 SQL 查询中的 SQL 查询。子查询允许您将复杂的操作分解为更小、更易于管理的部分，从而执行这些操作。子查询的基本类型 1. 单行子查询 SELECT * FROM Students WHERE age = (SELECT MAX(age) FROM Students); 仅返回一行结果 2. 多行子查询 SELECT * FROM Courses WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90); 返回多行结果

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 10: Triple Nested Subquery
> Task: Find the student who achieved the highest final grade across all courses.
> Expected Output: Student name and their highest grade.

**题目（中文翻译）**

> 问题 10：三重嵌套子查询 任务：查找所有课程中最终成绩最高的学生。预期输出：学生姓名及其最高成绩。

**参考答案**（SQL 原样）

```sql
SELECT full_name
FROM Students
WHERE student_id = (
SELECT student_id
FROM Course_Assignments
WHERE final_grade = (SELECT MAX(final_grade) FROM Course_Assignments)
);
10 business problems that require problem decomposition first and then nested subqueries
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 37 题（题干选项 + 正确答案）

**题目（英文原文）**

> 37. Which query calculates the average fee from Courses table?
> A) SELECT SUM(fee) FROM Courses
> B) SELECT AVG(fee) FROM Courses
> C) SELECT MEAN(fee) FROM Courses
> D) SELECT AVERAGE(fee) FROM Courses

**题目（中文翻译）**

> 37. 哪个查询计算 Courses 表中的平均费用？ A) SELECT SUM(fee) FROM Courses B) SELECT AVG(fee) FROM Courses C) SELECT MEAN(fee) FROM Courses D) SELECT AVERAGE(fee) FROM Courses

**正确答案**：B) SELECT AVG(fee) FROM Courses

### 多行子查询

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT *
FROM Chinook.PlaylistTrack
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 1 页（完整知识点块）

**课件原文**

> Introduction to
> Advanced-
> Data
> Manipulation 1
> Professors (Visiting):
> Dr. Hareesh (何玄)
> Zhong WeiBing (仲伟冰)

**中文翻译**

> 高级入门-Data手法1 教授（客座）：何玄博士 仲伟冰

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### 相关子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT e1.name, e1.salary, e1.department_id
FROM Employees e1
WHERE e1.salary > (
 SELECT AVG(e2.salary)
 FROM Employees e2
 WHERE e2.department_id = e1.department_id
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 12 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Example 3: Correlated Subquery
> Find employees who earn more than the average in their
> department
> SELECT e1.name, e1.salary, e1.department_id
> FROM Employees e1
> WHERE e1.salary > (
> SELECT AVG(e2.salary)
> FROM Employees e2
> WHERE e2.department_id = e1.department_id);
> Example 4: Subquery in SELECT clause
> Show each employee's salary and how it compares to department
> average
> SELECT
> name,
> salary,
> (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id =
> e1.department_id) as dept_avg_salary
> FROM Employees e1;
> Example 5: Subquery with EXISTS
> Find departments that have at least one employee earning over $80,000
> SELECT department_name
> FROM Departments d
> WHERE EXISTS (
> SELECT 1
> FROM Employees e
> WHERE e.department_id = d.department_id
> AND e.salary > 80000 );

**中文翻译**

> SQL 组织组织中的子查询 示例 3：相关子查询 查找收入高于 department SELECT e1.name, e1.salary, e1.department_id 平均水平的员工 FROMEmployees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROMEmployees e2 WHERE e2.department_id = e1.department_id); 示例 4：SELECT 子句中的子查询 显示每个员工的工资以及与部门 average SELECT 姓名、工资、(SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = 的比较情况e1.department_id) as dept_avg_salary FROM Employees e1; 示例 5：带有 EXISTS 的子查询 查找至少有一名员工收入超过 80,000 美元的部门 SELECT department_name FROM Departments d WHERE EXISTS ( SELECT 1 FROMEmployees e WHERE e.department_id = d.department_id AND e.salary > 80000 );

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

### 非相关子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 12 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Example 3: Correlated Subquery
> Find employees who earn more than the average in their
> department
> SELECT e1.name, e1.salary, e1.department_id
> FROM Employees e1
> WHERE e1.salary > (
> SELECT AVG(e2.salary)
> FROM Employees e2
> WHERE e2.department_id = e1.department_id);
> Example 4: Subquery in SELECT clause
> Show each employee's salary and how it compares to department
> average
> SELECT
> name,
> salary,
> (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id =
> e1.department_id) as dept_avg_salary
> FROM Employees e1;
> Example 5: Subquery with EXISTS
> Find departments that have at least one employee earning over $80,000
> SELECT department_name
> FROM Departments d
> WHERE EXISTS (
> SELECT 1
> FROM Employees e
> WHERE e.department_id = d.department_id
> AND e.salary > 80000 );

**中文翻译**

> SQL 组织组织中的子查询 示例 3：相关子查询 查找收入高于 department SELECT e1.name, e1.salary, e1.department_id 平均水平的员工 FROMEmployees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROMEmployees e2 WHERE e2.department_id = e1.department_id); 示例 4：SELECT 子句中的子查询 显示每个员工的工资以及与部门 average SELECT 姓名、工资、(SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = 的比较情况e1.department_id) as dept_avg_salary FROM Employees e1; 示例 5：带有 EXISTS 的子查询 查找至少有一名员工收入超过 80,000 美元的部门 SELECT department_name FROM Departments d WHERE EXISTS ( SELECT 1 FROMEmployees e WHERE e.department_id = d.department_id AND e.salary > 80000 );

### WHERE 中的子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

### SELECT 列中的子查询

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT
 name,
 salary,
 department_id,
 (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = e1.department_id) as dept_avg_salary
FROM Employees e1
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 12 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Example 3: Correlated Subquery
> Find employees who earn more than the average in their
> department
> SELECT e1.name, e1.salary, e1.department_id
> FROM Employees e1
> WHERE e1.salary > (
> SELECT AVG(e2.salary)
> FROM Employees e2
> WHERE e2.department_id = e1.department_id);
> Example 4: Subquery in SELECT clause
> Show each employee's salary and how it compares to department
> average
> SELECT
> name,
> salary,
> (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id =
> e1.department_id) as dept_avg_salary
> FROM Employees e1;
> Example 5: Subquery with EXISTS
> Find departments that have at least one employee earning over $80,000
> SELECT department_name
> FROM Departments d
> WHERE EXISTS (
> SELECT 1
> FROM Employees e
> WHERE e.department_id = d.department_id
> AND e.salary > 80000 );

**中文翻译**

> SQL 组织组织中的子查询 示例 3：相关子查询 查找收入高于 department SELECT e1.name, e1.salary, e1.department_id 平均水平的员工 FROMEmployees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROMEmployees e2 WHERE e2.department_id = e1.department_id); 示例 4：SELECT 子句中的子查询 显示每个员工的工资以及与部门 average SELECT 姓名、工资、(SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = 的比较情况e1.department_id) as dept_avg_salary FROM Employees e1; 示例 5：带有 EXISTS 的子查询 查找至少有一名员工收入超过 80,000 美元的部门 SELECT department_name FROM Departments d WHERE EXISTS ( SELECT 1 FROMEmployees e WHERE e.department_id = d.department_id AND e.salary > 80000 );

### EXISTS + SELECT 1

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT department_name
FROM Departments d
WHERE EXISTS (
 SELECT 1
 FROM Employees e
 WHERE e.department_id = d.department_id
 AND e.salary > 80000
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 12 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Example 3: Correlated Subquery
> Find employees who earn more than the average in their
> department
> SELECT e1.name, e1.salary, e1.department_id
> FROM Employees e1
> WHERE e1.salary > (
> SELECT AVG(e2.salary)
> FROM Employees e2
> WHERE e2.department_id = e1.department_id);
> Example 4: Subquery in SELECT clause
> Show each employee's salary and how it compares to department
> average
> SELECT
> name,
> salary,
> (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id =
> e1.department_id) as dept_avg_salary
> FROM Employees e1;
> Example 5: Subquery with EXISTS
> Find departments that have at least one employee earning over $80,000
> SELECT department_name
> FROM Departments d
> WHERE EXISTS (
> SELECT 1
> FROM Employees e
> WHERE e.department_id = d.department_id
> AND e.salary > 80000 );

**中文翻译**

> SQL 组织组织中的子查询 示例 3：相关子查询 查找收入高于 department SELECT e1.name, e1.salary, e1.department_id 平均水平的员工 FROMEmployees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROMEmployees e2 WHERE e2.department_id = e1.department_id); 示例 4：SELECT 子句中的子查询 显示每个员工的工资以及与部门 average SELECT 姓名、工资、(SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = 的比较情况e1.department_id) as dept_avg_salary FROM Employees e1; 示例 5：带有 EXISTS 的子查询 查找至少有一名员工收入超过 80,000 美元的部门 SELECT department_name FROM Departments d WHERE EXISTS ( SELECT 1 FROMEmployees e WHERE e.department_id = d.department_id AND e.salary > 80000 );

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 1:
-- Q1 Solution
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
-- Q2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Q3 Solution
SELECT
full_name,
enrollment_date,
(SELECT AVG(enrollment_date) FROM Students) as avg_enrollment_date
FROM Students;
-- Q4 Solution
SELECT DISTINCT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate > (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Q5 Solution
SELECT employee_code, full_name
FROM Instructors
WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);
-- Q6 Solution
SELECT student_code, full_name
FROM Students s
WHERE EXISTS (
SELECT 1
FROM Course_Assignments ca
WHERE ca.student_id = s.student_id
AND ca.final_grade > 85
);
-- Q7 Solution
SELECT course_code, course_name, fee_amount
FROM Courses
WHERE fee_amount = (SELECT MAX(fee_amount) FROM Courses);
-- Q8 Solution
SELECT full_name
FROM Students
WHERE student_id IN (
SELECT stude …
```

### CTE（WITH 子句）

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0
used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */
USE movies
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 6: EXISTS Subquery
> Task: Find students who have at least one course assignment with a final grade above 85.
> Expected Output: Student codes and names of students who have high grades.

**题目（中文翻译）**

> 问题 6：EXISTS 子查询任务：查找至少有一项课程作业且最终成绩高于 85 分的学生。预期输出：学生代码和成绩较高的学生姓名。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 35 题（题干选项 + 正确答案）

**题目（英文原文）**

> 35. Which query finds names starting with 'A'?
> A) SELECT * FROM Students WHERE name = 'A%'
> B) SELECT * FROM Students WHERE name LIKE 'A%'
> C) SELECT * FROM Students WHERE name START WITH 'A'
> D) SELECT * FROM Students WHERE name CONTAINS 'A'

**题目（中文翻译）**

> 35.哪个查询找到以“A”开头的名字？ A) SELECT * FROM Students WHERE name = 'A%' B) SELECT * FROM Students WHERE name LIKE 'A%' C) SELECT * FROM Students WHERE name START WITH 'A' D) SELECT * FROM Students WHERE name CONTAINS 'A'

**正确答案**：B) SELECT * FROM Students WHERE name LIKE 'A%'

## 8. 聚合函数

### COUNT(*)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw
```

- 出处：`Session 7 with Solutions.pdf`，第 6 页（完整知识点块）

**课件原文**

> Before we start: today’s practice database
> 1 Open the script
> In MySQL Workbench: File › Open SQL Script… and select
> S7_practice_db.sql (shared with today’s slides).
> 2 Run it
> Click the lightning icon (Execute all) or press Ctrl+Shift+Enter. It
> creates the schema s7_practice with 4 small, deliberately messy
> tables.
> 3 Refresh and check
> Refresh the SCHEMAS panel, then run the check query on the
> right. You should get 12 / 14 / 8 / 8 rows.
> 4 Keep the HIT SQL Db for now
> We will use this one later
> USE s7_practice;
> SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows
> FROM customers_raw
> UNION ALL SELECT 'orders', COUNT(*) FROM orders
> UNION ALL SELECT 'employees', COUNT(*) FROM employees
> UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw;
> Result
> table_name nb_rows
> customers_raw 12
> orders 14
> employees 8
> products_raw 8

**中文翻译**

> 开始之前：今天的练习数据库 1 在 MySQL Workbench 中打开脚本：文件 › 打开 SQL 脚本…并选择 S7_practice_db.sql（与今天的幻灯片共享）。 2 运行它 单击闪电图标（全部执行）或按 Ctrl+Shift+Enter。它使用 4 个小的、故意混乱的表创建模式 s7_practice。 3 刷新并选中刷新SCHEMAS 面板，然后运行右侧的检查查询。您应该得到 12 / 14 / 8 / 8 行。 4 暂时保留 HIT SQL Db 我们稍后会使用这个 USE s7_practice; SELECT 'customers_raw' AS table_name, COUNT(*) AS nb_rows FROM customers_raw UNION ALL SELECT 'orders', COUNT(*) FROM orders UNION ALL SELECT 'employees', COUNT(*) FROM employees UNION ALL SELECT 'products_raw', COUNT(*) FROM products_raw; Result table_name nb_rows customers_raw 12 订单 14 名员工 8 products_raw 8

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 2:
-- Problem 1 Solution
SELECT student_code, full_name, final_grade
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND final_grade > (SELECT AVG(final_grade) FROM Course_Assignments);
-- Problem 2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id NOT IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Problem 3 Solution
SELECT employee_code, full_name, monthly_salary
FROM Instructors
WHERE monthly_salary > (SELECT AVG(monthly_salary) FROM Instructors);
-- Problem 4 Solution
SELECT current_level, COUNT(*) as student_count
FROM Students
GROUP BY current_level
HAVING COUNT(*) > (SELECT AVG(level_count) FROM
(SELECT COUNT(*) as level_count FROM Students GROUP BY current_level) as levels);
-- Problem 5 Solution
SELECT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate < (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Problem 6 Solution
SELECT DISTINCT s.full_name
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.course_id IN (
SELECT course_id FROM Courses
WHERE fee_amount > (SELECT AVG(fee_amount) FROM Courses …
```

- 出处：`Question_with_Answers-2025mid_term_SET_B(updated).docx`，第 37 题（题干选项 + 正确答案）

**题目（英文原文）**

> 37. Which query counts total students in Students table?

**题目（中文翻译）**

> 37.哪个查询统计学生表中的学生总数？

**正确答案**：B) SELECT COUNT(*) FROM Students

### COUNT(列)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 2:
-- Problem 1 Solution
SELECT student_code, full_name, final_grade
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND final_grade > (SELECT AVG(final_grade) FROM Course_Assignments);
-- Problem 2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id NOT IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Problem 3 Solution
SELECT employee_code, full_name, monthly_salary
FROM Instructors
WHERE monthly_salary > (SELECT AVG(monthly_salary) FROM Instructors);
-- Problem 4 Solution
SELECT current_level, COUNT(*) as student_count
FROM Students
GROUP BY current_level
HAVING COUNT(*) > (SELECT AVG(level_count) FROM
(SELECT COUNT(*) as level_count FROM Students GROUP BY current_level) as levels);
-- Problem 5 Solution
SELECT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate < (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Problem 6 Solution
SELECT DISTINCT s.full_name
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.course_id IN (
SELECT course_id FROM Courses
WHERE fee_amount > (SELECT AVG(fee_amount) FROM Courses …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 33 题（题干选项 + 正确答案）

**题目（英文原文）**

> 33. Which function calculates the number of characters in a string?
> A) COUNT()
> B) LENGTH()
> C) SIZE()
> D) CHAR_COUNT()

**题目（中文翻译）**

> 33.哪个函数计算字符串中的字符数？ A) COUNT() B) LENGTH() C) SIZE() D) CHAR_COUNT()

**正确答案**：B) LENGTH()

### SUM(列)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT
 m1.country,
 m1.director_name,
 ROUND(SUM(m2.gross),0) AS total_gross
FROM metadata m1 -- m1 for metadata 1 (alias table 1)
JOIN metadata m2 -- m2 for metadata 1 (alias table 2)
 ON m1.director_name = m2.director_name
GROUP BY
 m1.director_name,
 m1.country
ORDER BY
 m1.country
```

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 37 题（题干选项 + 正确答案）

**题目（英文原文）**

> 37. Which query calculates the average fee from Courses table?
> A) SELECT SUM(fee) FROM Courses
> B) SELECT AVG(fee) FROM Courses
> C) SELECT MEAN(fee) FROM Courses
> D) SELECT AVERAGE(fee) FROM Courses

**题目（中文翻译）**

> 37. 哪个查询计算 Courses 表中的平均费用？ A) SELECT SUM(fee) FROM Courses B) SELECT AVG(fee) FROM Courses C) SELECT MEAN(fee) FROM Courses D) SELECT AVERAGE(fee) FROM Courses

**正确答案**：B) SELECT AVG(fee) FROM Courses

### AVG(列)

- 出处：`subquery_practise.sql`（练习脚本，无页码）

```sql
SELECT name, salary
FROM Employees
WHERE salary > (SELECT AVG(salary) FROM Employees)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Business Problem 1: High-Performing Students
> Scenario: The institute wants to identify students who are performing above average to offer them advanced courses.
> Decomposition Steps:
> What's the average final grade across all students?
> Which students have grades higher than this average?
> Write the SQL:

**题目（中文翻译）**

> 业务问题 1：表现优异的学生 场景：学院希望找出表现高于平均水平的学生，为他们提供高级课程。分解步骤：所有学生的平均最终成绩是多少？哪些学生的成绩高于平均水平？编写SQL：

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, final_grade
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND final_grade > (SELECT AVG(final_grade) FROM Course_Assignments);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 37 题（题干选项 + 正确答案）

**题目（英文原文）**

> 37. Which query calculates the average fee from Courses table?
> A) SELECT SUM(fee) FROM Courses
> B) SELECT AVG(fee) FROM Courses
> C) SELECT MEAN(fee) FROM Courses
> D) SELECT AVERAGE(fee) FROM Courses

**题目（中文翻译）**

> 37. 哪个查询计算 Courses 表中的平均费用？ A) SELECT SUM(fee) FROM Courses B) SELECT AVG(fee) FROM Courses C) SELECT MEAN(fee) FROM Courses D) SELECT AVERAGE(fee) FROM Courses

**正确答案**：B) SELECT AVG(fee) FROM Courses

### MIN(列)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES
(101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100),
(102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800),
(103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300),
(104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL),
(105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000),
(106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 1728649800),
(107, 'Chen Jie', 'chen.jie@hit.edu.cn', '', '138-0000-3333', '08/05/2024', 1733384700),
(108, 'Omar Haddad', NULL, 'Paris', '+33 6 98 76 54 32', '30/05/2024', 1725207600),
(109, 'zhang min', 'zhang.min@example.com', 'Harbin', '139 0000 2222', '2024-06-14', 1735380000),
(110, 'Sofia Rossi', 'sofia.rossi@example.it', 'Milan', 'N/A', '01/07/2024', 1724076600),
(111, 'Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1717413060),
(112, 'Lucas Martin', 'lucas.martin@example.fr', 'NULL', '0700000000', '13/07/2024', 1735687800)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 27 页（完整知识点块）

**课件原文**

> 27
> Applicant MySQL Workbench
> Applicant details
> Admin
> View details
> License list
> Store data Retrieve data
> MySQL database
> Primary key
> Candidate key
> Applicant details
> RelationshipsEntities Attributes
> License approvalApplicant detailsname
> License listID
> phone_number
> age
> license_number
> O- level DFD
> Step 2: Make the 0-level DFD and attribute, entity, relationship
> table

**中文翻译**

> 27 申请人 MySQL Workbench 申请人详细信息 Admin 查看详细信息 许可证列表 存储数据 检索数据 MySQL 数据库 主键 候选密钥 申请人详细信息 关系实体 属性 许可证审批申请人详细信息名称 许可证列表ID phone_number age license_number O 级 DFD 第 2 步：制作 0 级 DFD 和属性、实体、关系 table

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### MAX(列)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT MAX(rating) AS Max_Rating
 FROM ratings
 WHERE movieId = 160
```

- 出处：`Practice 2 - Session 8 Solutions.sql`（脚本注释，无页码）

**课件原文**

> Using the ratings table, select the users that gave the maximum rating to the movie with movieId 160

**中文翻译**

> 使用评分表，选择对 movieId 160 的电影给予最高评分的用户

- 出处：`Advanced-Data Manipulation 1.pdf`，第 9 页（完整知识点块）

**课件原文**

> Introduction to sub-queries in SQL
> Organization 组
> 织
> Introduction to SQL Subqueries
> A subquery (also called an inner query or nested query) is a SQL query nested inside another SQL
> query. Subqueries allow you to perform complex operations by breaking them down into smaller, more
> manageable parts.
> Basic Types of Subqueries
> 1. Single-Row Subqueries
> SELECT * FROM Students
> WHERE age = (SELECT MAX(age) FROM Students);
> Return only one row of results
> 2. Multiple-Row Subqueries
> SELECT * FROM Courses
> WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90);
> Return multiple rows of results

**中文翻译**

> SQL 组织中的子查询简介 SQL 子查询简介 子查询（也称为内部查询或嵌套查询）是嵌套在另一个 SQL 查询中的 SQL 查询。子查询允许您将复杂的操作分解为更小、更易于管理的部分，从而执行这些操作。子查询的基本类型 1. 单行子查询 SELECT * FROM Students WHERE age = (SELECT MAX(age) FROM Students); 仅返回一行结果 2. 多行子查询 SELECT * FROM Courses WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90); 返回多行结果

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 10: Triple Nested Subquery
> Task: Find the student who achieved the highest final grade across all courses.
> Expected Output: Student name and their highest grade.

**题目（中文翻译）**

> 问题 10：三重嵌套子查询 任务：查找所有课程中最终成绩最高的学生。预期输出：学生姓名及其最高成绩。

**参考答案**（SQL 原样）

```sql
SELECT full_name
FROM Students
WHERE student_id = (
SELECT student_id
FROM Course_Assignments
WHERE final_grade = (SELECT MAX(final_grade) FROM Course_Assignments)
);
10 business problems that require problem decomposition first and then nested subqueries
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 40 题（题干选项 + 正确答案）

**题目（英文原文）**

> 40. Given: Products (id, name, price). Which query finds the most expensive product?
> A) SELECT MAX(price) FROM Products
> B) SELECT TOP(price) FROM Products
> C) SELECT HIGHEST(price) FROM Products
> D) SELECT FIRST(price) FROM Products

**题目（中文翻译）**

> 40. 给定：产品（id、名称、价格）。哪个查询找到最昂贵的产品？ A) SELECT MAX(price) FROM Products B) SELECT TOP(price) FROM Products C) SELECT HIGHEST(price) FROM Products D) SELECT FIRST(price) FROM Products

**正确答案**：A) SELECT MAX(price) FROM Products

### ROUND(数值, 位数)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*The last question: Show the country of origin for each Director and their Gross earnings rounded to 0
used to answer this question, even without needing to use a SELF JOIN - for example by grouping the data */
USE movies
```

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 34 题（题干选项 + 正确答案）

**题目（英文原文）**

> 34. What does: SELECT ROUND(15.75, 1) return?
> A) 15
> B) 15.7
> C) 15.8
> D) 16

**题目（中文翻译）**

> 34. What does: SELECT ROUND(15.75, 1) return? A) 15 B) 15.7 C) 15.8 D) 16

**正确答案**：C) 15.8

### MOD

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 24 题（题干选项 + 正确答案）

**题目（英文原文）**

> 24. The SQL command to add a new column to an existing table is:
> A) ADD COLUMN
> B) MODIFY TABLE
> C) ALTER TABLE
> D) UPDATE TABLE

**题目（中文翻译）**

> 24. 向现有表添加新列的 SQL 命令为： A) ADD COLUMN B) MODIFY TABLE C) ALTER TABLE D) UPDATE TABLE

**正确答案**：C) ALTER TABLE

## 9. 数值函数

### ABS(x)

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

### SIGN(x)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 2: IN Subquery
> Task: Find all courses that have students enrolled in them.
> Expected Output: Course codes and names of courses that have at least one student assignment.

**题目（中文翻译）**

> 问题 2：IN 子查询 任务：查找所有有学生注册的课程。预期输出：至少有一项学生作业的课程代码和课程名称。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 19 题（题干选项 + 正确答案）

**题目（英文原文）**

> 19. What is the purpose of normalization in database design?
> A) To make databases faster
> B) To reduce data redundancy
> C) To increase security
> D) To improve backup

**题目（中文翻译）**

> 19. 数据库设计中规范化的目的是什么？ A) 提高数据库速度 B) 减少数据冗余 C) 提高安全性 D) 改进备份

**正确答案**：B) To reduce data redundancy

### SQRT(x)

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

### GREATEST(...)

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

### LEAST(...)

- 出处：`Advanced-Data Manipulation 1.pdf`，第 12 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Example 3: Correlated Subquery
> Find employees who earn more than the average in their
> department
> SELECT e1.name, e1.salary, e1.department_id
> FROM Employees e1
> WHERE e1.salary > (
> SELECT AVG(e2.salary)
> FROM Employees e2
> WHERE e2.department_id = e1.department_id);
> Example 4: Subquery in SELECT clause
> Show each employee's salary and how it compares to department
> average
> SELECT
> name,
> salary,
> (SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id =
> e1.department_id) as dept_avg_salary
> FROM Employees e1;
> Example 5: Subquery with EXISTS
> Find departments that have at least one employee earning over $80,000
> SELECT department_name
> FROM Departments d
> WHERE EXISTS (
> SELECT 1
> FROM Employees e
> WHERE e.department_id = d.department_id
> AND e.salary > 80000 );

**中文翻译**

> SQL 组织组织中的子查询 示例 3：相关子查询 查找收入高于 department SELECT e1.name, e1.salary, e1.department_id 平均水平的员工 FROMEmployees e1 WHERE e1.salary > ( SELECT AVG(e2.salary) FROMEmployees e2 WHERE e2.department_id = e1.department_id); 示例 4：SELECT 子句中的子查询 显示每个员工的工资以及与部门 average SELECT 姓名、工资、(SELECT AVG(salary) FROM Employees e2 WHERE e2.department_id = 的比较情况e1.department_id) as dept_avg_salary FROM Employees e1; 示例 5：带有 EXISTS 的子查询 查找至少有一名员工收入超过 80,000 美元的部门 SELECT department_name FROM Departments d WHERE EXISTS ( SELECT 1 FROMEmployees e WHERE e.department_id = d.department_id AND e.salary > 80000 );

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 2: IN Subquery
> Task: Find all courses that have students enrolled in them.
> Expected Output: Course codes and names of courses that have at least one student assignment.

**题目（中文翻译）**

> 问题 2：IN 子查询 任务：查找所有有学生注册的课程。预期输出：至少有一项学生作业的课程代码和课程名称。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

### ACOS

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

### ASIN

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

### ATAN / ATAN2

- 出处：`Data Query Language with SQL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Numeric functions
> 18
> DescriptionFunction
> Returns the absolute value of a numberABS
> Returns the arc cosine of a numberACOS
> Returns the arc sine of a numberASIN
> Returns the arc tangent of one or two numbersATAN
> Returns the arc tangent of two numbersATAN2
> Returns the average value of an expressionAVG
> Returns the number of records returned by a select queryCOUNT
> Returns the greatest value of the list of argumentsGREATEST
> Returns the smallest value of the list of argumentsLEAST
> Returns the maximum value in a set of valuesMAX
> Returns the minimum value in a set of valuesMIN
> Returns the remainder of a number divided by another numberMOD
> Returns the sign of a numberSIGN
> Returns the square root of a numberSQRT
> Calculates the sum of a set of valuesSUM

**中文翻译**

> 数值函数 18 DescriptionFunction 返回数字的绝对值ABS 返回数字的反余弦ACOS 返回数字的反正弦ASIN 返回一个或两个数字的反正切ATAN 返回两个数字的反正切ATAN2 返回表达式的平均值AVG 返回选择查询返回的记录数COUNT 返回参数列表的最大值GREATEST 返回参数列表的最小值argumentLEAST 返回一组值中的最大值MAX 返回一组值中的最小值MIN 返回一个数字除以另一个数字的余数MOD 返回数字的符号SIGN 返回数字的平方根SQRT 计算一组值的总和SUM

## 10. 字符串函数

### UPPER / UCASE

- 出处：`Data Query Language with SQL.pdf`，第 20 页（完整知识点块）

**课件原文**

> String functions
> 20
> String functions
> We will look at a practical example that uses
> them. In our movies table, the movie titles
> are stored using combinations of lower- and
> upper-case letters. Suppose we want to get
> a query list that returns the movie titles in
> upper case letters. We can use the “UCASE”
> function to do that. It takes a string as a
> parameter and converts all the letters to
> upper case. The script shown below
> demonstrates the use of the “UCASE”
> function.
> UCASE(text)
> HERE
> •UCASE(`title`) is the built-in function that takes the title as
> a parameter and returns it in upper case letters with the
> alias name `upper_case_title`.
> Syntax
> Queries:
> SELECT UCASE(emp_name) from employee;

**中文翻译**

> String functions 20 String functions We will look at a practical example that uses them. In our movies table, the movie titles are stored using combinations of lower- and upper-case letters. Suppose we want to get a query list that returns the movie titles in upper case letters. We can use the “UCASE” function to do that. It takes a string as a parameter and converts all the letters to upper case. The script shown below demonstrates the use of the “UCASE” function. UCASE(text) HERE •UCASE(`title`) is the built-in function that takes the title as a parameter and returns it in upper case letters with the alias name `upper_case_title`. Syntax Queries: SELECT UCASE(emp_name) from employee;

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 32 题（题干选项 + 正确答案）

**题目（英文原文）**

> 32. What will: SELECT UPPER('hello') return?
> A) HELLO
> B) Hello
> C) hello
> D) Error

**题目（中文翻译）**

> 32. What will: SELECT UPPER('hello') return? A) HELLO B) Hello C) hello D) Error

**正确答案**：A) HELLO

### LOWER / LCASE

- 出处：`Data Query Language with SQL.pdf`，第 20 页（完整知识点块）

**课件原文**

> String functions
> 20
> String functions
> We will look at a practical example that uses
> them. In our movies table, the movie titles
> are stored using combinations of lower- and
> upper-case letters. Suppose we want to get
> a query list that returns the movie titles in
> upper case letters. We can use the “UCASE”
> function to do that. It takes a string as a
> parameter and converts all the letters to
> upper case. The script shown below
> demonstrates the use of the “UCASE”
> function.
> UCASE(text)
> HERE
> •UCASE(`title`) is the built-in function that takes the title as
> a parameter and returns it in upper case letters with the
> alias name `upper_case_title`.
> Syntax
> Queries:
> SELECT UCASE(emp_name) from employee;

**中文翻译**

> String functions 20 String functions We will look at a practical example that uses them. In our movies table, the movie titles are stored using combinations of lower- and upper-case letters. Suppose we want to get a query list that returns the movie titles in upper case letters. We can use the “UCASE” function to do that. It takes a string as a parameter and converts all the letters to upper case. The script shown below demonstrates the use of the “UCASE” function. UCASE(text) HERE •UCASE(`title`) is the built-in function that takes the title as a parameter and returns it in upper case letters with the alias name `upper_case_title`. Syntax Queries: SELECT UCASE(emp_name) from employee;

- 出处：`Question_with_Answers-2025mid_term_SET_B(updated).docx`，第 32 题（题干选项 + 正确答案）

**题目（英文原文）**

> 32. What will: SELECT LOWER('DATABASE') return?

**题目（中文翻译）**

> 32. What will: SELECT LOWER('DATABASE') return?

**正确答案**：B) database

### LENGTH

- 出处：`DDL.pdf`，第 16 页（完整知识点块）

**课件原文**

> Common Numeric Data Types
> 16
> INT − A normal-sized integer that can be signed or unsigned. If
> signed, the allowable range is from -2147483648 to 2147483647.
> FLOAT − A floating-point number that cannot be unsigned.
> Decimal precision can go to 24 places for a FLOAT.
> DOUBLE − A double precision ﬂoaƟng-point number that cannot
> be unsigned. Decimal precision can go to 53 places for a DOUBLE.
> REAL is a synonym for DOUBLE.
> DECIMAL(M,D) − An unpacked floating-point number that cannot
> be unsigned. In the unpacked decimals, each decimal
> corresponds to one byte. Defining the display length (M) and the
> number of decimals (D) is required. NUMERIC is a synonym for
> DECIMAL.
> Common Numeric
> Data Types
> DOUBLE
> FLOAT
> INT
> DECIMAL

**中文翻译**

> Common Numeric Data Types 16 INT − A normal-sized integer that can be signed or unsigned. If signed, the allowable range is from -2147483648 to 2147483647. FLOAT − A floating-point number that cannot be unsigned. Decimal precision can go to 24 places for a FLOAT. DOUBLE − A double precision ﬂoaƟng-point number that cannot be unsigned. Decimal precision can go to 53 places for a DOUBLE. REAL is a synonym for DOUBLE. DECIMAL(M,D) − An unpacked floating-point number that cannot be unsigned. In the unpacked decimals, each decimal corresponds to one byte. Defining the display length (M) and the number of decimals (D) is required. NUMERIC is a synonym for DECIMAL. Common Numeric Data Types DOUBLE FLOAT INT DECIMAL

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 33 题（题干选项 + 正确答案）

**题目（英文原文）**

> 33. Which function calculates the number of characters in a string?
> A) COUNT()
> B) LENGTH()
> C) SIZE()
> D) CHAR_COUNT()

**题目（中文翻译）**

> 33.哪个函数计算字符串中的字符数？ A) COUNT() B) LENGTH() C) SIZE() D) CHAR_COUNT()

**正确答案**：B) LENGTH()

### CHAR_LENGTH

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### LEFT(串, n)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PT.TrackId, PT.PlaylistId, TR.Name, TR.Composer
FROM PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 17 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 17
> MySQL JOINS are used with SELECT
> statement. It is used to retrieve data from
> multiple tables. It is performed whenever
> you need to fetch records from two or more
> tables.
> There are three types of MySQL
> joins:
> 1. MySQL INNER JOIN (or sometimes called
> simple join)
> 2. MySQL LEFT OUTER JOIN (or sometimes
> called LEFT JOIN)
> 3. MySQL RIGHT OUTER JOIN (or
> sometimes called RIGHT JOIN)
> MySQL
> joins
> MySQL RIGHT OUTER JOIN
> MySQL LEFT OUTER JOIN
> MySQL INNER JOIN

**中文翻译**

> DML - 数据操作语言 17 MySQL JOINS 与 SELECT 语句一起使用。它用于从多个表中检索数据。每当您需要从两个或多个表中获取记录时就会执行它。 MySQL 连接共有三种类型： 1. MySQL INNER JOIN (or sometimes called simple join) 2. MySQL LEFT OUTER JOIN (or sometimes called LEFT JOIN) 3. MySQL RIGHT OUTER JOIN (or sometimes called RIGHT JOIN) MySQL joins MySQL RIGHT OUTER JOIN MySQL LEFT OUTER JOIN MySQL INNER JOIN

### RIGHT(串, n)

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT rt.movieId, rating, userId, genres
 FROM movies AS mv RIGHT JOIN ratings AS rt
 ON mv.movieId = rt.movieId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 17 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 17
> MySQL JOINS are used with SELECT
> statement. It is used to retrieve data from
> multiple tables. It is performed whenever
> you need to fetch records from two or more
> tables.
> There are three types of MySQL
> joins:
> 1. MySQL INNER JOIN (or sometimes called
> simple join)
> 2. MySQL LEFT OUTER JOIN (or sometimes
> called LEFT JOIN)
> 3. MySQL RIGHT OUTER JOIN (or
> sometimes called RIGHT JOIN)
> MySQL
> joins
> MySQL RIGHT OUTER JOIN
> MySQL LEFT OUTER JOIN
> MySQL INNER JOIN

**中文翻译**

> DML - 数据操作语言 17 MySQL JOINS 与 SELECT 语句一起使用。它用于从多个表中检索数据。每当您需要从两个或多个表中获取记录时就会执行它。 MySQL 连接共有三种类型： 1. MySQL INNER JOIN (or sometimes called simple join) 2. MySQL LEFT OUTER JOIN (or sometimes called LEFT JOIN) 3. MySQL RIGHT OUTER JOIN (or sometimes called RIGHT JOIN) MySQL joins MySQL RIGHT OUTER JOIN MySQL LEFT OUTER JOIN MySQL INNER JOIN

### TRIM(串)

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### REPLACE(串, 旧, 新)

- 出处：`S7_practice_db.sql`（脚本注释，无页码）

**课件原文**

> Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).

**中文翻译**

> 需要 MySQL 8.0 或更高版本（CTE、窗口函数、REGEXP_REPLACE）。

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：场景说明）

**原文**

> Problem Statement: Sino-French International Education Center
> Scenario:
> The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course.
> Table creation and sample data insert SQL script is here:
> Subquery practice questions (to be solved without using JOINs):

**中文翻译**

> 问题陈述：中法国际教育中心场景：The Franco-Chinese Institute for Academic Exchange (FCI) in Shanghai manages student enrollments, French language courses, and instructor assignments. They need a relational database to replace their Excel files. The system must track students, courses, and which instructor teaches which course. 表创建和示例数据插入 SQL 脚本在这里：子查询练习题（不使用 JOIN 解决）：

### SUBSTRING(串, 位置, 长度)

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### CONCAT(...)

- 出处：`Final Project Assignment Instructions.pdf`，第 2 页（完整知识点块）

**课件原文**

> 2 of 4
> Instructions for Data Cleaning, Enrichment, and Pipeline Building
> Exploring and Understanding the Data:
> • First, familiarize yourselves with the structure, dimensions, and formats of the
> provided customer datasets across multiple files.
> • In this activity, list down all the irregularities, errors/problems you identify from
> the data. Pay close attention to variables, values, units, and data types as
> covered in this course.
> • Discuss and match each of the issues you found with solutions you can apply
> using Tableau Prep Builder. This includes concepts covered in this course,
> such as SQL JOINS, UNIONS, and many functions (e.g., Concatenation,
> Substrings, Trimming, Replacing, Splitting, etc.,), as well as logical
> expressions (i.e., IF, THEN, ELSE IF, ELSE, END). You also need to decide
> how you will handle NULLS, empty strings, outliers, and similar problems.
> • NB: Not all data prep issues are solved by functions and logical expressions.
> If some fields do not load appropriately, you may need to check and adjust the
> file formats from the data source. Always opt for open standard formats rather
> than proprietary standard formats as they parse data easily in Tableau Prep
> Builder (and  …

**中文翻译**

> 2 of 4 Instructions for Data Cleaning, Enrichment, and Pipeline Building Exploring and Understanding the Data: • First, familiarize yourselves with the structure, dimensions, and formats of the provided customer datasets across multiple files. • In this activity, list down all the irregularities, errors/problems you identify from the data. Pay close attention to variables, values, units, and data types as covered in this course. • Discuss and match each of the issues you found with solutions you can apply using Tableau Prep Builder. This includes concepts covered in this course, such as SQL JOINS, UNIONS, and many functions (e.g., Concatenation, Substrings, Trimming, Replacing, Splitting, etc.,), as well as logical expressions (i.e., IF, THEN, ELSE IF, ELSE, END). You also need to decide how you will handle NULLS, empty strings, outliers, and similar problems. • NB: Not all data prep issues are solved by functions and logical expressions. If some fields do not load appropriately, you may need to check and adjust the file formats from the data source. Always opt for open standard formats rather than proprietary standard formats as they parse data easily in Tableau Prep Builder (and  …

### INSTR / LOCATE

- 出处：`DDL.pdf`，第 12 页（完整知识点块）

**课件原文**

> DDL commands
> 12
> DDL is short name of Data Definition Language,
> which deals with database schemas and
> descriptions, of how the data should reside in the
> database.
> • CREATE - to create a database and its objects like
> (table, index, views, store procedure, function,
> and triggers)
> • ALTER - alters the structure of the existing
> database
> • DROP - delete objects from the database
> • TRUNCATE - remove all records from a table,
> including all spaces allocated for the records are
> removed
> • COMMENT - add comments to the data
> dictionary
> • RENAME - rename an object
> DDL commands
> DROP
> ALTER
> CREATE
> TRUNCATE
> COMMENT
> RENAME

**中文翻译**

> DDL 命令 12 DDL 是数据定义语言的简称，它处理数据库模式和 descriptions, of how the data should reside in the 数据库。 • CREATE - 创建数据库及其对象（如 (table, index, views, store procedure, function, 和触发器） • ALTER - 更改现有 database 的结构 • DROP - 从数据库 • TRUNCATE - remove all records from a table, 中删除对象，包括为记录分配的所有空间为 removed • COMMENT - 向数据添加注释 dictionary • RENAME - 重命名对象 DDL 命令 DROP ALTER CREATE TRUNCATE COMMENT RENAME

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 5: NOT IN Subquery
> Task: Find instructors who are not currently assigned to teach any courses.
> Expected Output: Instructor names and employee codes who have no course assignments.

**题目（中文翻译）**

> 问题 5：NOT IN 子查询 任务：查找当前未分配教授任何课程的教师。预期输出：没有课程作业的教师姓名和员工代码。


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

### REPEAT(串, n)

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### REVERSE(串)

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### FORMAT(x, 位数)

- 出处：`Advanced-Data Manipulation 1.pdf`，第 26 页（完整知识点块）

**课件原文**

> 26
> Problem statement
> When a Harbin resident reaches the age of 18, he or she can apply for a driver's license. Many applicants apply for a
> driver's license, and their data must be stored and managed systematically. To solve this issue, create a database to
> store the information of a driver’s license applicant. As input, the database will collect the user’s name, citizen ID,
> phone number, and age. Extend the DFD diagram, either an ER diagram or Relationship Database Design (RDD), and
> build a Microsoft PowerApps application.
> Breakdown 1 Breakdown 2
> Aggregate (Datapoint)NounVerb
> nameNamethe database will collect
> IDCitizen IDthe database will collect
> phone_numberPhone numberthe database will collect
> ageAgethe database will collect
> eligibleEligibilityreaches the age of 18, he or she can apply for a
> driver's license.
> Input
> Store
> Process
> License application
> Details of
> candidate
> Above 18
> Below 18
> Equal to 18
> Store applicant’s
> information
> Step 1: Breakdown the information to aggregate datapoints

**中文翻译**

> 26 Problem statement When a Harbin resident reaches the age of 18, he or she can apply for a driver's license. Many applicants apply for a driver's license, and their data must be stored and managed systematically. To solve this issue, create a database to store the information of a driver’s license applicant. As input, the database will collect the user’s name, citizen ID, phone number, and age. Extend the DFD diagram, either an ER diagram or Relationship Database Design (RDD), and build a Microsoft PowerApps application. Breakdown 1 Breakdown 2 Aggregate (Datapoint)NounVerb nameNamethe database will collect IDCitizen IDthe database will collect phone_numberPhone numberthe database will collect ageAgethe database will collect eligibleEligibilityreaches the age of 18, he or she can apply for a driver's license. Input Store Process License application Details of candidate Above 18 Below 18 Equal to 18 Store applicant’s information Step 1: Breakdown the information to aggregate datapoints

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 8. Add instructor with minimal information:
> Employee Code: EMP-FR003
> Name: Antoine Moreau
> Nationality: French
> Leave other fields as NULL

**题目（中文翻译）**

> 8. Add instructor with minimal information: Employee Code: EMP-FR003 Name: Antoine Moreau Nationality: French Leave other fields as NULL


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### ASCII(字符)

- 出处：`Data Query Language with SQL.pdf`，第 21 页（完整知识点块）

**课件原文**

> String functions
> 21
> DescriptionFunction
> Returns the ASCII value for the specific characterASCII
> Returns the length of a string (in characters)CHAR_LENGTH
> Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT
> Inserts a string within a string at the specified position and for a certain number of charactersINSERT
> Returns the position of the first occurrence of a string in another stringINSTR
> Converts a string to lower-caseLCASE
> Extracts a number of characters from a string (starting from left)LEFT
> Returns the length of a string (in bytes)LENGTH
> Returns the position of the first occurrence of a substring in a stringLOCATE
> Converts a string to lower-caseLOWER
> Repeats a string as many times as specifiedREPEAT
> Replaces all occurrences of a substring within a string, with a new substringREPLACE
> Reverses a string and returns the resultREVERSE
> Extracts a number of characters from a string (starting from right)RIGHT
> Removes leading and trailing spaces from a stringTRIM
> Converts a string to upper-caseUCASE
> Converts a string to upper-caseUPPER

**中文翻译**

> 字符串函数 21 DescriptionFunction 返回特定字符的 ASCII 值ASCII Returns the length of a string (in characters)CHAR_LENGTH Formats a number to a format like "#,###,###.##", rounded to a specified number of decimal placesFORMAT 在字符串中的指定位置插入一定数量的字符INSERT 返回字符串在另一个字符串中第一次出现的位置INSTR 将字符串转换为小写LCASE Extracts a number of characters from a string (starting from left)LEFT Returns the length of a string (in bytes)LENGTH 返回子字符串在字符串中第一次出现的位置LOCATE 转换字符串转小写LOWER 将字符串重复指定的次数REPEAT 将字符串中所有出现的子字符串替换为新的子字符串REPLACE 反转字符串并返回结果REVERSE Extracts a number of characters from a string (starting from right)RIGHT 删除字符串的前导和尾随空格TRIM 将字符串转换为大写UCASE 将字符串转换为大写UPPER

### INSERT(串, 位置, 长度, 新串)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES
(101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100),
(102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800),
(103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300),
(104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL),
(105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000),
(106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 1728649800),
(107, 'Chen Jie', 'chen.jie@hit.edu.cn', '', '138-0000-3333', '08/05/2024', 1733384700),
(108, 'Omar Haddad', NULL, 'Paris', '+33 6 98 76 54 32', '30/05/2024', 1725207600),
(109, 'zhang min', 'zhang.min@example.com', 'Harbin', '139 0000 2222', '2024-06-14', 1735380000),
(110, 'Sofia Rossi', 'sofia.rossi@example.it', 'Milan', 'N/A', '01/07/2024', 1724076600),
(111, 'Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1717413060),
(112, 'Lucas Martin', 'lucas.martin@example.fr', 'NULL', '0700000000', '13/07/2024', 1735687800)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 1. Insert a new student:
> Student Code: STU2024004
> Name: Chen Wei
> Gender: Male
> Nationality: Chinese
> Level: A2

**题目（中文翻译）**

> 1. 插入一名新学生： 学生号：STU2024004 姓名：陈伟 性别：男 国籍：中国 级别：A2

**参考答案**（SQL 原样）

```sql
Date of Birth: 2001-07-15
INSERT INTO Students (student_code, full_name, gender, date_of_birth, nationality, current_level)
VALUES ('STU2024004', 'Chen Wei', 'Male', '2001-07-15', 'Chinese', 'A2');
```

## 11. 日期与时间函数

### ADDDATE

- 出处：`Data Query Language with SQL.pdf`，第 22 页（完整知识点块）

**课件原文**

> Date functions
> 22
> DescriptionFunction
> Adds a time/date interval to a date and
> then returns the date
> ADDDATE
> Adds a time interval to a time/datetime
> and then returns the time/datetime
> ADDTIME
> Returns the current dateCURDATE
> Returns the current dateCURRENT
> _DATE
> Returns the current timeCURRENT
> _TIME
> Returns the current date and timeCURRENT
> _TIMESTA
> MP
> Returns the current timeCURTIME
> Queries:
> SELECT CURRENT_TIMESTAMP();
> Date functions
> MySQL provides a set of functions using
> which you can manipulate date and time
> values.

**中文翻译**

> Date functions 22 DescriptionFunction Adds a time/date interval to a date and then returns the date ADDDATE Adds a time interval to a time/datetime and then returns the time/datetime ADDTIME Returns the current dateCURDATE Returns the current dateCURRENT _DATE Returns the current timeCURRENT _TIME Returns the current date and timeCURRENT _TIMESTA MP Returns the current timeCURTIME Queries: SELECT CURRENT_TIMESTAMP(); Date functions MySQL provides a set of functions using which you can manipulate date and time values.

### ADDTIME

- 出处：`Data Query Language with SQL.pdf`，第 22 页（完整知识点块）

**课件原文**

> Date functions
> 22
> DescriptionFunction
> Adds a time/date interval to a date and
> then returns the date
> ADDDATE
> Adds a time interval to a time/datetime
> and then returns the time/datetime
> ADDTIME
> Returns the current dateCURDATE
> Returns the current dateCURRENT
> _DATE
> Returns the current timeCURRENT
> _TIME
> Returns the current date and timeCURRENT
> _TIMESTA
> MP
> Returns the current timeCURTIME
> Queries:
> SELECT CURRENT_TIMESTAMP();
> Date functions
> MySQL provides a set of functions using
> which you can manipulate date and time
> values.

**中文翻译**

> Date functions 22 DescriptionFunction Adds a time/date interval to a date and then returns the date ADDDATE Adds a time interval to a time/datetime and then returns the time/datetime ADDTIME Returns the current dateCURDATE Returns the current dateCURRENT _DATE Returns the current timeCURRENT _TIME Returns the current date and timeCURRENT _TIMESTA MP Returns the current timeCURTIME Queries: SELECT CURRENT_TIMESTAMP(); Date functions MySQL provides a set of functions using which you can manipulate date and time values.

### CURDATE / CURRENT_DATE

- 出处：`Data Query Language with SQL.pdf`，第 22 页（完整知识点块）

**课件原文**

> Date functions
> 22
> DescriptionFunction
> Adds a time/date interval to a date and
> then returns the date
> ADDDATE
> Adds a time interval to a time/datetime
> and then returns the time/datetime
> ADDTIME
> Returns the current dateCURDATE
> Returns the current dateCURRENT
> _DATE
> Returns the current timeCURRENT
> _TIME
> Returns the current date and timeCURRENT
> _TIMESTA
> MP
> Returns the current timeCURTIME
> Queries:
> SELECT CURRENT_TIMESTAMP();
> Date functions
> MySQL provides a set of functions using
> which you can manipulate date and time
> values.

**中文翻译**

> Date functions 22 DescriptionFunction Adds a time/date interval to a date and then returns the date ADDDATE Adds a time interval to a time/datetime and then returns the time/datetime ADDTIME Returns the current dateCURDATE Returns the current dateCURRENT _DATE Returns the current timeCURRENT _TIME Returns the current date and timeCURRENT _TIMESTA MP Returns the current timeCURTIME Queries: SELECT CURRENT_TIMESTAMP(); Date functions MySQL provides a set of functions using which you can manipulate date and time values.

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 5. Enroll a student in a course:
> Student ID: 1
> Course ID: 2
> Instructor ID: 1
> Enrollment Date: Today's date

**题目（中文翻译）**

> 5. Enroll a student in a course: Student ID: 1 Course ID: 2 Instructor ID: 1 Enrollment Date: Today's date

**参考答案**（SQL 原样）

```sql
INSERT INTO Course_Assignments (course_id, instructor_id, student_id, enrollment_date)
VALUES (2, 1, 1, CURDATE());
DIY Questions
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 36 题（题干选项 + 正确答案）

**题目（英文原文）**

> 36. What will: SELECT CURDATE() return?
> A) Current time
> B) Current date
> C) Current timestamp
> D) Current year

**题目（中文翻译）**

> 36. What will: SELECT CURDATE() return? A) Current time B) Current date C) Current timestamp D) Current year

**正确答案**：B) Current date

### CURRENT_TIME / CURTIME

- 出处：`Data Query Language with SQL.pdf`，第 22 页（完整知识点块）

**课件原文**

> Date functions
> 22
> DescriptionFunction
> Adds a time/date interval to a date and
> then returns the date
> ADDDATE
> Adds a time interval to a time/datetime
> and then returns the time/datetime
> ADDTIME
> Returns the current dateCURDATE
> Returns the current dateCURRENT
> _DATE
> Returns the current timeCURRENT
> _TIME
> Returns the current date and timeCURRENT
> _TIMESTA
> MP
> Returns the current timeCURTIME
> Queries:
> SELECT CURRENT_TIMESTAMP();
> Date functions
> MySQL provides a set of functions using
> which you can manipulate date and time
> values.

**中文翻译**

> Date functions 22 DescriptionFunction Adds a time/date interval to a date and then returns the date ADDDATE Adds a time interval to a time/datetime and then returns the time/datetime ADDTIME Returns the current dateCURDATE Returns the current dateCURRENT _DATE Returns the current timeCURRENT _TIME Returns the current date and timeCURRENT _TIMESTA MP Returns the current timeCURTIME Queries: SELECT CURRENT_TIMESTAMP(); Date functions MySQL provides a set of functions using which you can manipulate date and time values.

### CURRENT_TIMESTAMP

- 出处：`Data Query Language with SQL.pdf`，第 22 页（完整知识点块）

**课件原文**

> Date functions
> 22
> DescriptionFunction
> Adds a time/date interval to a date and
> then returns the date
> ADDDATE
> Adds a time interval to a time/datetime
> and then returns the time/datetime
> ADDTIME
> Returns the current dateCURDATE
> Returns the current dateCURRENT
> _DATE
> Returns the current timeCURRENT
> _TIME
> Returns the current date and timeCURRENT
> _TIMESTA
> MP
> Returns the current timeCURTIME
> Queries:
> SELECT CURRENT_TIMESTAMP();
> Date functions
> MySQL provides a set of functions using
> which you can manipulate date and time
> values.

**中文翻译**

> Date functions 22 DescriptionFunction Adds a time/date interval to a date and then returns the date ADDDATE Adds a time interval to a time/datetime and then returns the time/datetime ADDTIME Returns the current dateCURDATE Returns the current dateCURRENT _DATE Returns the current timeCURRENT _TIME Returns the current date and timeCURRENT _TIMESTA MP Returns the current timeCURTIME Queries: SELECT CURRENT_TIMESTAMP(); Date functions MySQL provides a set of functions using which you can manipulate date and time values.

### NOW()

- 出处：`DDL.pdf`，第 15 页（完整知识点块）

**课件原文**

> Data Types
> 15
> Properly defining the fields in a table is important to
> the overall optimization of your database. You
> should use only the type and size of field you really
> need to use. For example, do not define a field 10
> characters wide, if you know you are only going to
> use 2 characters. These type of fields (or columns)
> are also referred to as data types, after the type of
> data you will be storing in those fields.
> MySQL uses many different data types broken into
> three categories −
> 1. Numeric
> 2. Date and Time
> 3. String Types.
> Data Types
> Date and Time
> String Types.
> Numeric

**中文翻译**

> Data Types 15 Properly defining the fields in a table is important to the overall optimization of your database. You should use only the type and size of field you really need to use. For example, do not define a field 10 characters wide, if you know you are only going to use 2 characters. These type of fields (or columns) are also referred to as data types, after the type of data you will be storing in those fields. MySQL uses many different data types broken into three categories − 1. Numeric 2. Date and Time 3. String Types. Data Types Date and Time String Types. Numeric

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Business Problem 4: Popular Course Levels
> Scenario: The marketing team wants to know which language levels are most popular among students.
> Decomposition Steps:
> What are the current levels of enrolled students?
> Which levels have above-average enrollment?

**题目（中文翻译）**

> Business Problem 4: Popular Course Levels Scenario: The marketing team wants to know which language levels are most popular among students. Decomposition Steps: What are the current levels of enrolled students? Which levels have above-average enrollment?


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### YEAR() / MONTH() / DAY()

- 出处：`DDL.pdf`，第 19 页（完整知识点块）

**课件原文**

> Common Date and Time Types
> 19
> DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999-
> 12-31. For example, December 30th, 1973 would be stored as 1973-12-
> 30.
> DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS
> format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For
> example, 3:30 in the afternoon on December 30th, 1973 would be
> stored as 1973-12-30 15:30:00.
> TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and
> sometime in 2037. This looks like the previous DATETIME format, only
> without the hyphens between numbers; 3:30 in the afternoon on
> December 30th, 1973, would be stored as 19731230153000 (
> YYYYMMDDHHMMSS ).
> Common Date
> and Time Types TIMESTAMP
> DATETIME
> DATE
> TIME
> YEAR(M)

**中文翻译**

> Common Date and Time Types 19 DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999- 12-31. For example, December 30th, 1973 would be stored as 1973-12- 30. DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For example, 3:30 in the afternoon on December 30th, 1973 would be stored as 1973-12-30 15:30:00. TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and sometime in 2037. This looks like the previous DATETIME format, only without the hyphens between numbers; 3:30 in the afternoon on December 30th, 1973, would be stored as 19731230153000 ( YYYYMMDDHHMMSS ). Common Date and Time Types TIMESTAMP DATETIME DATE TIME YEAR(M)

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Business Problem 3: Salary Benchmarking
> Scenario: HR needs to find instructors who earn more than the company's average salary for budget analysis.
> Decomposition Steps:
> What's the average monthly salary of all instructors?
> Which instructors have salaries above this average?
> Write the SQL:

**题目（中文翻译）**

> Business Problem 3: Salary Benchmarking Scenario: HR needs to find instructors who earn more than the company's average salary for budget analysis. Decomposition Steps: What's the average monthly salary of all instructors? Which instructors have salaries above this average? Write the SQL:


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 36 题（题干选项 + 正确答案）

**题目（英文原文）**

> 36. What will: SELECT CURDATE() return?
> A) Current time
> B) Current date
> C) Current timestamp
> D) Current year

**题目（中文翻译）**

> 36. What will: SELECT CURDATE() return? A) Current time B) Current date C) Current timestamp D) Current year

**正确答案**：B) Current date

### DATE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 17 题（题干选项 + 正确答案）

**题目（英文原文）**

> 17. Which key uniquely identifies each record in a table?
> A) Foreign key
> B) Primary key
> C) Candidate key
> D) Alternate key

**题目（中文翻译）**

> 17. 哪个键唯一标识表中的每条记录？ A) Foreign key B) Primary key C) Candidate key D) Alternate key

**正确答案**：B) Primary key

## 12. 高级函数、类型转换与 NULL

### CASE

- 出处：`DDL.pdf`，第 17 页（完整知识点块）

**课件原文**

> Common String Types
> 17
> CHAR(M) − A ﬁxed-length string between 1 and 255 characters in
> length (for example CHAR(5)), right-padded with spaces to the specified
> length when stored. Defining a length is not required, but the default is
> 1.
> VARCHAR(M) − A variable-length string between 1 and 255 characters
> in length. For example, VARCHAR(25). You must define a length when
> creating a VARCHAR field.
> BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters.
> BLOBs are "Binary Large Objects" and are used to store large amounts
> of binary data, such as images or other types of files. Fields defined as
> TEXT also hold large amounts of data. The difference between the two
> is that the sorts and comparisons on the stored data are case sensitive
> on BLOBs and are not case sensitive in TEXT fields. You do not specify a
> length with BLOB or TEXT.
> Common String
> Types
> BLOB or TEXT
> VARCHAR(M)
> CHAR(M)
> ENUM

**中文翻译**

> Common String Types 17 CHAR(M) − A ﬁxed-length string between 1 and 255 characters in length (for example CHAR(5)), right-padded with spaces to the specified length when stored. Defining a length is not required, but the default is 1. VARCHAR(M) − A variable-length string between 1 and 255 characters in length. For example, VARCHAR(25). You must define a length when creating a VARCHAR field. BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters. BLOBs are "Binary Large Objects" and are used to store large amounts of binary data, such as images or other types of files. Fields defined as TEXT also hold large amounts of data. The difference between the two is that the sorts and comparisons on the stored data are case sensitive on BLOBs and are not case sensitive in TEXT fields. You do not specify a length with BLOB or TEXT. Common String Types BLOB or TEXT VARCHAR(M) CHAR(M) ENUM

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

### IF(条件, 真值, 假值)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 5 页（完整知识点块）

**课件原文**

> Overview of SQL Branches
> Organization 组织
> What is SQL?
> SQL (Structured Query Language) is used to interact with
> relational databases.
> Why SQL?
> SQL is divided into various branches, each with specific
> types of commands:
> • DML (Data Manipulation Language): Used for data
> handling within tables.
> • DQL (Data Query Language): Focuses on querying and
> retrieving data.
> • DDL (Data Definition Language): Deals with defining
> and modifying the structure of database objects.

**中文翻译**

> SQL 分支概述 组织 组织 什么是 SQL？ SQL（结构化查询语言）用于与关系数据库交互。为什么是 SQL？ SQL 分为不同的分支，每个分支都有特定类型的命令： • DML（数据操作语言）：用于表内的数据处理。 • DQL（数据查询语言）：专注于查询和检索数据。 • DDL（数据定义语言）：处理定义和修改数据库对象的结构。

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Business Problem 1: High-Performing Students
> Scenario: The institute wants to identify students who are performing above average to offer them advanced courses.
> Decomposition Steps:
> What's the average final grade across all students?
> Which students have grades higher than this average?
> Write the SQL:

**题目（中文翻译）**

> 业务问题 1：表现优异的学生 场景：学院希望找出表现高于平均水平的学生，为他们提供高级课程。分解步骤：所有学生的平均最终成绩是多少？哪些学生的成绩高于平均水平？编写SQL：

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, final_grade
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND final_grade > (SELECT AVG(final_grade) FROM Course_Assignments);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 8 题（题干选项 + 正确答案）

**题目（英文原文）**

> 8. Which database feature creates an optimized access path to quickly retrieve specific records from large tables?
> A) View
> B) Index
> C) Stored Procedure
> D) Foreign Key

**题目（中文翻译）**

> 8. 哪个数据库功能创建了优化的访问路径以从大型表中快速检索特定记录？ A) 查看 B) Index C) 存储过程 D) Foreign Key

**正确答案**：B) Index

### IFNULL(表达式, 替换值)

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

### NULLIF(a, b)

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

### ISNULL

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

### CAST(表达式 AS 类型)

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

### CONVERT(...)

- 出处：`DDL.pdf`，第 32 页（完整知识点块）

**课件原文**

> 32
> Applicant
> details
> IDName
> Phone
> number Age
> License listLicense approval
> IDName
> License
> number
> applicant_details
> citizen_id
> applicant_name
> phone_number
> age
> Step 4: Convert ER diagram OR RDD
> to columns for table

**中文翻译**

> 32 Applicant details IDName Phone number Age License listLicense approval IDName License number applicant_details citizen_id applicant_name phone_number age Step 4: Convert ER diagram OR RDD to columns for table

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

### REGEXP_REPLACE

- 出处：`S7_practice_db.sql`（脚本注释，无页码）

**课件原文**

> Requires MySQL 8.0 or later (CTEs, window functions, REGEXP_REPLACE).

**中文翻译**

> 需要 MySQL 8.0 或更高版本（CTE、窗口函数、REGEXP_REPLACE）。

### VERSION()

- 出处：`S7_practice_db.sql`（脚本注释，无页码）

**课件原文**

> Check your version with: SELECT VERSION();

**中文翻译**

> 使用以下命令检查您的版本：SELECT VERSION();

- 出处：`Data Query Language with SQL.pdf`，第 12 页（完整知识点块）

**课件原文**

> SELECT statement (with WHERE clause )
> 12
> DescriptionOperator
> Equal=
> Greater than>
> Less than<
> Greater than or equal>=
> Less than or equal<=
> Not equal. Note: In some versions of SQL this operator may be
> written as !=
> <>
> Between a certain rangeBETWEEN
> Search for a patternLIKE
> To specify multiple possible values for a columnIN

**中文翻译**

> SELECT statement (with WHERE clause ) 12 DescriptionOperator 等于=大于>小于<大于等于>=小于等于<=不等于。注意：在某些版本的 SQL 中，此运算符可能会写为 != <> 在某个范围之间 BETWEEN 搜索模式LIKE 为列指定多个可能的值IN

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### DATABASE()

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
DROP DATABASE IF EXISTS s7_practice
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 10. Create a new B2 level course:
> Course Code: FR-B2-01
> Course Name: French Upper Intermediate
> Level: B2
> Capacity: 12 students
> Status: Active

**题目（中文翻译）**

> 10. 创建新的 B2 级别课程： 课程代码：FR-B2-01 课程名称：法语中高级 级别：B2 容量：12 名学生 状态：活动

**参考答案**（SQL 原样）

```sql
UPDATE Statements (10 Questions)
Update a student's level:
Change Chen Wei's level from A2 to B1
Use student ID in WHERE clause
Increase a course fee:
Add 10% to course ID 3's fee
Update only this specific course
Give an instructor a raise:
Increase salary by 2000 RMB for instructor ID 3
Update only this instructor
Correct a student's phone number:
Change phone number for student ID 8 to '+86-139-1234-5678'
Update only this student
Extend a course end date:
Change end date for course ID 1 to 2024-07-15
Update only this course
Update student attendance:
Set attendance to 95% for assignment ID 1
Update only this assignment record
Activate a course:
Set is_active to TRUE for course ID 2
Update only this course
Change instructor specialization:
Update instructor ID 3's specialization to "Business French"
Update only this instructor
Update a student's level:
Change student ID 6's level from A1 to A2
Update only this student
Update instructor email:
Change email domain from @fci.edu.cn to @fci-institute.cn for instructor ID 1
Update only this instructor
DELETE Statements (10 Questions)
Remove a specific student:
Delete student ID 6 from the database
Use primary key in WHERE clause
Delete …
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### BIN

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
INSERT INTO customers_raw VALUES
(101, ' Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1734686100),
(102, 'MARIE DUPONT', 'marie.dupont@em-lyon.com', 'Lyon', '06-12-34-56-78', '17/02/2024', 1730572800),
(103, 'zhang min', 'Zhang.Min@Example.com', 'harbin ', '13900002222', '29/02/2024', 1735596300),
(104, 'Tom Baker', 'tom.baker@example.com', NULL, NULL, '11/03/2024', NULL),
(105, 'Anna Schmidt', 'anna.schmidt@example.de', 'N/A', '+49 30 1234567', '02/04/2024', 1720944000),
(106, 'Marie Dupont', 'MARIE.DUPONT@em-lyon.com ', 'Lyon', '0612345678', '20/04/2024', 1728649800),
(107, 'Chen Jie', 'chen.jie@hit.edu.cn', '', '138-0000-3333', '08/05/2024', 1733384700),
(108, 'Omar Haddad', NULL, 'Paris', '+33 6 98 76 54 32', '30/05/2024', 1725207600),
(109, 'zhang min', 'zhang.min@example.com', 'Harbin', '139 0000 2222', '2024-06-14', 1735380000),
(110, 'Sofia Rossi', 'sofia.rossi@example.it', 'Milan', 'N/A', '01/07/2024', 1724076600),
(111, 'Li Wei', 'li.wei@hit.edu.cn', 'Harbin', '+86 138 0000 1111', '05/01/2024', 1717413060),
(112, 'Lucas Martin', 'lucas.martin@example.fr', 'NULL', '0700000000', '13/07/2024', 1735687800)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 1 页（完整知识点块）

**课件原文**

> Introduction to
> Advanced-
> Data
> Manipulation 1
> Professors (Visiting):
> Dr. Hareesh (何玄)
> Zhong WeiBing (仲伟冰)

**中文翻译**

> 高级入门-Data手法1 教授（客座）：何玄博士 仲伟冰

- 出处：`Question_with_Answers-2025mid_term_SET_B(updated).docx`，第 39 题（题干选项 + 正确答案）

**题目（英文原文）**

> 39. Which operator is used to combine multiple conditions?

**题目（中文翻译）**

> 39. Which operator is used to combine multiple conditions?

**正确答案**：A) AND

### BINARY

- 出处：`DDL.pdf`，第 17 页（完整知识点块）

**课件原文**

> Common String Types
> 17
> CHAR(M) − A ﬁxed-length string between 1 and 255 characters in
> length (for example CHAR(5)), right-padded with spaces to the specified
> length when stored. Defining a length is not required, but the default is
> 1.
> VARCHAR(M) − A variable-length string between 1 and 255 characters
> in length. For example, VARCHAR(25). You must define a length when
> creating a VARCHAR field.
> BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters.
> BLOBs are "Binary Large Objects" and are used to store large amounts
> of binary data, such as images or other types of files. Fields defined as
> TEXT also hold large amounts of data. The difference between the two
> is that the sorts and comparisons on the stored data are case sensitive
> on BLOBs and are not case sensitive in TEXT fields. You do not specify a
> length with BLOB or TEXT.
> Common String
> Types
> BLOB or TEXT
> VARCHAR(M)
> CHAR(M)
> ENUM

**中文翻译**

> Common String Types 17 CHAR(M) − A ﬁxed-length string between 1 and 255 characters in length (for example CHAR(5)), right-padded with spaces to the specified length when stored. Defining a length is not required, but the default is 1. VARCHAR(M) − A variable-length string between 1 and 255 characters in length. For example, VARCHAR(25). You must define a length when creating a VARCHAR field. BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters. BLOBs are "Binary Large Objects" and are used to store large amounts of binary data, such as images or other types of files. Fields defined as TEXT also hold large amounts of data. The difference between the two is that the sorts and comparisons on the stored data are case sensitive on BLOBs and are not case sensitive in TEXT fields. You do not specify a length with BLOB or TEXT. Common String Types BLOB or TEXT VARCHAR(M) CHAR(M) ENUM

### CONV

- 出处：`DDL.pdf`，第 32 页（完整知识点块）

**课件原文**

> 32
> Applicant
> details
> IDName
> Phone
> number Age
> License listLicense approval
> IDName
> License
> number
> applicant_details
> citizen_id
> applicant_name
> phone_number
> age
> Step 4: Convert ER diagram OR RDD
> to columns for table

**中文翻译**

> 32 Applicant details IDName Phone number Age License listLicense approval IDName License number applicant_details citizen_id applicant_name phone_number age Step 4: Convert ER diagram OR RDD to columns for table

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 6. Add a conversation course:
> Course Code: FR-CONV-01
> Course Name: French Conversation Advanced
> Level: C1
> Hours: 40
> Fee: 2200.00 RMB
> Schedule: Tue/Thu 18:00-20:00

**题目（中文翻译）**

> 6. Add a conversation course: Course Code: FR-CONV-01 Course Name: French Conversation Advanced Level: C1 Hours: 40 Fee: 2200.00 RMB Schedule: Tue/Thu 18:00-20:00


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### CONNECTION_ID

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

### CURRENT_USER

- 出处：`Data Query Language with SQL.pdf`，第 24 页（完整知识点块）

**课件原文**

> Advanced functions
> 24
> DescriptionFunction
> Returns a binary representation of a numberBIN
> Converts a value to a binary stringBINARY
> Goes through conditions and return a value when the first condition is metCASE
> Converts a value (of any type) into a specified datatypeCAST
> Returns the unique connection ID for the current connectionCONNECTION_ID
> Converts a number from one numeric base system to anotherCONV
> Converts a value into the specified datatype or character setCONVERT
> Returns the user name and host name for the MySQL account that the server used to authenticate the
> current client
> CURRENT_USER
> Returns the name of the current databaseDATABASE
> Returns a value if a condition is TRUE, or another value if a condition is FALSEIF
> Return a specified value if the expression is NULL, otherwise return the expressionIFNULL
> Returns 1 or 0 depending on whether an expression is NULLISNULL
> Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is
> returned
> NULLIF

**中文翻译**

> 高级函数 24 DescriptionFunction 返回数字的二进制表示形式 BIN 将值转换为二进制字符串 BINARY 遍历条件并在满足第一个条件时返回值 CASE 将值（任何类型）转换为指定的数据类型 CAST 返回当前连接的唯一连接 ID CONNECTION_ID 将数字从一个数字基系统转换为另一个 CONV 将值转换为指定的数据类型或字符集 CONVERT 返回用户名和服务器用于验证当前客户端的 MySQL 帐户的主机名 CURRENT_USER 返回当前数据库的名称DATABASE 如果条件为 TRUE，则返回一个值；如果条件为 FALSEIF，则返回另一个值 Return a specified value if the expression is NULL, otherwise return the expressionIFNULL 根据表达式是否为 NULLISNULL，返回 1 或 0 Compares two expressions and returns NULL if they are equal. Otherwise, the first expression is returned NULLIF

## 13. 事务控制（TCL）与权限控制（DCL）

### COMMIT

- 出处：`Session 10.pdf`，第 15 页（完整知识点块）

**课件原文**

> Step 1: Back up the data
> Save the original file you have
> received and work with a copy
> Most RDBMS will allow you to only
> SELECT (or read) the data you
> need to clean without editing the
> original dataset until you are ready
> to commit the changes

**中文翻译**

> Step 1: Back up the data Save the original file you have received and work with a copy Most RDBMS will allow you to only SELECT (or read) the data you need to clean without editing the original dataset until you are ready to commit the changes

### ROLLBACK

- 出处：`Session 7 with Solutions.pdf`，第 10 页（完整知识点块）

**课件原文**

> Different Branches of SQL
> DDL
> Data definition
> language for creating
> and modifying the
> database structure
> DROP
> CREATE
> TRUNCATE
> ALTER
> DML
> Data manipulation
> language for adding,
> updating, or deleting
> data in the database
> UPDATE
> INSERT
> CALL
> DELETE
> LOCK
> EXPLAIN
> TCL
> Transaction Control
> Language: for grouping
> a set of tasks into a
> single execution unit.
> SAVEPOINT
> COMMIT
> SET
> Transaction
> ROLLBACK
> SET
> Constrain
> DQL
> Data query language
> (DQL) for reading and
> querying data from the
> database
> SELECT
> DCL
> Data Control
> Language for granting,
> revoking, and controlling
> access to the data
> GRANT
> SQL Commands

**中文翻译**

> Different Branches of SQL DDL Data definition language for creating and modifying the database structure DROP CREATE TRUNCATE ALTER DML Data manipulation language for adding, updating, or deleting data in the database UPDATE INSERT CALL DELETE LOCK EXPLAIN TCL Transaction Control Language: for grouping a set of tasks into a single execution unit. SAVEPOINT COMMIT SET Transaction ROLLBACK SET Constrain DQL Data query language (DQL) for reading and querying data from the database SELECT DCL Data Control Language for granting, revoking, and controlling access to the data GRANT SQL Commands

### SAVEPOINT

- 出处：`Session 7 with Solutions.pdf`，第 10 页（完整知识点块）

**课件原文**

> Different Branches of SQL
> DDL
> Data definition
> language for creating
> and modifying the
> database structure
> DROP
> CREATE
> TRUNCATE
> ALTER
> DML
> Data manipulation
> language for adding,
> updating, or deleting
> data in the database
> UPDATE
> INSERT
> CALL
> DELETE
> LOCK
> EXPLAIN
> TCL
> Transaction Control
> Language: for grouping
> a set of tasks into a
> single execution unit.
> SAVEPOINT
> COMMIT
> SET
> Transaction
> ROLLBACK
> SET
> Constrain
> DQL
> Data query language
> (DQL) for reading and
> querying data from the
> database
> SELECT
> DCL
> Data Control
> Language for granting,
> revoking, and controlling
> access to the data
> GRANT
> SQL Commands

**中文翻译**

> Different Branches of SQL DDL Data definition language for creating and modifying the database structure DROP CREATE TRUNCATE ALTER DML Data manipulation language for adding, updating, or deleting data in the database UPDATE INSERT CALL DELETE LOCK EXPLAIN TCL Transaction Control Language: for grouping a set of tasks into a single execution unit. SAVEPOINT COMMIT SET Transaction ROLLBACK SET Constrain DQL Data query language (DQL) for reading and querying data from the database SELECT DCL Data Control Language for granting, revoking, and controlling access to the data GRANT SQL Commands

### TRANSACTION

- 出处：`DataModeling.pdf`，第 23 页（完整知识点块）

**课件原文**

> Step 1: Find the NOUNS (Entities)
> From the problem statement, the main things we need to track are:
> ________________ - The items sold (like coffee and pastries)
> ________________ - The people who make purchases
> ________________ - The transaction when something is bought
> ________________ - The stock of items available
> ________________ - The staff who work at the cafe

**中文翻译**

> Step 1: Find the NOUNS (Entities) From the problem statement, the main things we need to track are: ________________ - The items sold (like coffee and pastries) ________________ - The people who make purchases ________________ - The transaction when something is bought ________________ - The stock of items available ________________ - The staff who work at the cafe

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 5 题（题干选项 + 正确答案）

**题目（英文原文）**

> 5. In relational databases, which component ensures data persistence and manages physical storage operations?
> A) Query Optimizer
> B) Storage Manager
> C) Transaction Coordinator
> D) Data Dictionary

**题目（中文翻译）**

> 5. In relational databases, which component ensures data persistence and manages physical storage operations? A) Query Optimizer B) Storage Manager C) Transaction Coordinator D) Data Dictionary

**正确答案**：B) Storage Manager

### GRANT

- 出处：`Session 7 with Solutions.pdf`，第 10 页（完整知识点块）

**课件原文**

> Different Branches of SQL
> DDL
> Data definition
> language for creating
> and modifying the
> database structure
> DROP
> CREATE
> TRUNCATE
> ALTER
> DML
> Data manipulation
> language for adding,
> updating, or deleting
> data in the database
> UPDATE
> INSERT
> CALL
> DELETE
> LOCK
> EXPLAIN
> TCL
> Transaction Control
> Language: for grouping
> a set of tasks into a
> single execution unit.
> SAVEPOINT
> COMMIT
> SET
> Transaction
> ROLLBACK
> SET
> Constrain
> DQL
> Data query language
> (DQL) for reading and
> querying data from the
> database
> SELECT
> DCL
> Data Control
> Language for granting,
> revoking, and controlling
> access to the data
> GRANT
> SQL Commands

**中文翻译**

> Different Branches of SQL DDL Data definition language for creating and modifying the database structure DROP CREATE TRUNCATE ALTER DML Data manipulation language for adding, updating, or deleting data in the database UPDATE INSERT CALL DELETE LOCK EXPLAIN TCL Transaction Control Language: for grouping a set of tasks into a single execution unit. SAVEPOINT COMMIT SET Transaction ROLLBACK SET Constrain DQL Data query language (DQL) for reading and querying data from the database SELECT DCL Data Control Language for granting, revoking, and controlling access to the data GRANT SQL Commands

## 14. 数据类型

### INT

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 1 页（完整知识点块）

**课件原文**

> Introduction to
> Advanced-
> Data
> Manipulation 1
> Professors (Visiting):
> Dr. Hareesh (何玄)
> Zhong WeiBing (仲伟冰)

**中文翻译**

> 高级入门-Data手法1 教授（客座）：何玄博士 仲伟冰

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Business Problem 5: Attendance Issues
> Scenario: Student services needs to identify students with below-average attendance for intervention.
> Decomposition Steps:
> What's the average attendance rate across all course assignments?
> Which students have attendance below this average?
> Write the SQL:

**题目（中文翻译）**

> Business Problem 5: Attendance Issues Scenario: Student services needs to identify students with below-average attendance for intervention. Decomposition Steps: What's the average attendance rate across all course assignments? Which students have attendance below this average? Write the SQL:


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 2 题（题干选项 + 正确答案）

**题目（英文原文）**

> 2. The process of transforming raw facts into meaningful information is called:
> A) Data processing
> B) Information cycle
> C) Knowledge conversion
> D) Data mining

**题目（中文翻译）**

> 2. 将原始事实转化为有意义的信息的过程称为： A）数据处理 B）信息循环 C）知识转换 D）数据挖掘

**正确答案**：A) Data processing

### FLOAT

- 出处：`DDL.pdf`，第 16 页（完整知识点块）

**课件原文**

> Common Numeric Data Types
> 16
> INT − A normal-sized integer that can be signed or unsigned. If
> signed, the allowable range is from -2147483648 to 2147483647.
> FLOAT − A floating-point number that cannot be unsigned.
> Decimal precision can go to 24 places for a FLOAT.
> DOUBLE − A double precision ﬂoaƟng-point number that cannot
> be unsigned. Decimal precision can go to 53 places for a DOUBLE.
> REAL is a synonym for DOUBLE.
> DECIMAL(M,D) − An unpacked floating-point number that cannot
> be unsigned. In the unpacked decimals, each decimal
> corresponds to one byte. Defining the display length (M) and the
> number of decimals (D) is required. NUMERIC is a synonym for
> DECIMAL.
> Common Numeric
> Data Types
> DOUBLE
> FLOAT
> INT
> DECIMAL

**中文翻译**

> Common Numeric Data Types 16 INT − A normal-sized integer that can be signed or unsigned. If signed, the allowable range is from -2147483648 to 2147483647. FLOAT − A floating-point number that cannot be unsigned. Decimal precision can go to 24 places for a FLOAT. DOUBLE − A double precision ﬂoaƟng-point number that cannot be unsigned. Decimal precision can go to 53 places for a DOUBLE. REAL is a synonym for DOUBLE. DECIMAL(M,D) − An unpacked floating-point number that cannot be unsigned. In the unpacked decimals, each decimal corresponds to one byte. Defining the display length (M) and the number of decimals (D) is required. NUMERIC is a synonym for DECIMAL. Common Numeric Data Types DOUBLE FLOAT INT DECIMAL

### DOUBLE

- 出处：`DDL.pdf`，第 16 页（完整知识点块）

**课件原文**

> Common Numeric Data Types
> 16
> INT − A normal-sized integer that can be signed or unsigned. If
> signed, the allowable range is from -2147483648 to 2147483647.
> FLOAT − A floating-point number that cannot be unsigned.
> Decimal precision can go to 24 places for a FLOAT.
> DOUBLE − A double precision ﬂoaƟng-point number that cannot
> be unsigned. Decimal precision can go to 53 places for a DOUBLE.
> REAL is a synonym for DOUBLE.
> DECIMAL(M,D) − An unpacked floating-point number that cannot
> be unsigned. In the unpacked decimals, each decimal
> corresponds to one byte. Defining the display length (M) and the
> number of decimals (D) is required. NUMERIC is a synonym for
> DECIMAL.
> Common Numeric
> Data Types
> DOUBLE
> FLOAT
> INT
> DECIMAL

**中文翻译**

> Common Numeric Data Types 16 INT − A normal-sized integer that can be signed or unsigned. If signed, the allowable range is from -2147483648 to 2147483647. FLOAT − A floating-point number that cannot be unsigned. Decimal precision can go to 24 places for a FLOAT. DOUBLE − A double precision ﬂoaƟng-point number that cannot be unsigned. Decimal precision can go to 53 places for a DOUBLE. REAL is a synonym for DOUBLE. DECIMAL(M,D) − An unpacked floating-point number that cannot be unsigned. In the unpacked decimals, each decimal corresponds to one byte. Defining the display length (M) and the number of decimals (D) is required. NUMERIC is a synonym for DECIMAL. Common Numeric Data Types DOUBLE FLOAT INT DECIMAL

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 7: Double Nested Subquery
> Task: Find the course with the highest fee amount in the institute.
> Expected Output: Course code, name, and fee amount of the most expensive course.

**题目（中文翻译）**

> Question 7: Double Nested Subquery Task: Find the course with the highest fee amount in the institute. Expected Output: Course code, name, and fee amount of the most expensive course.


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

### DECIMAL(M,D)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE orders (
 order_id INT PRIMARY KEY,
 customer_id INT,
 order_date DATE,
 amount DECIMAL(10,2),
 status VARCHAR(12)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
SQL Script copy:
-- Create Database
CREATE DATABASE FCI_Institute;
USE FCI_Institute;
-- Table 1: Students information
CREATE TABLE Students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
gender ENUM('Male', 'Female'),
date_of_birth DATE,
nationality VARCHAR(50),
id_number VARCHAR(18) UNIQUE,
wechat_id VARCHAR(50),
phone_number VARCHAR(20),
enrollment_date DATE,
current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')
);
-- Table 2: Courses information
CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_name VARCHAR(100) NOT NULL,
language_level ENUM('A1', 'A2', 'B1', 'B2', 'C1'),
course_hours INT,
fee_amount DECIMAL(10,2),
start_date DATE,
end_date DATE,
schedule_info VARCHAR(100),
max_capacity INT,
is_active BOOLEAN DEFAULT TRUE
);
-- Table 3: Instructors information
CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
employee_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
nationality VARCHAR(50),
specialization VARCHAR(100),
hire_date DATE,
phone_number VARCHAR(20),
email VARCHAR(100),
monthly_salary DECIMAL(10,2), …
```

- 出处：`Question_with_Answers-2025mid_term_SET_B(updated).docx`，第 22 题（题干选项 + 正确答案）

**题目（英文原文）**

> 22. Which data type is suitable for storing monetary values?

**题目（中文翻译）**

> 22. Which data type is suitable for storing monetary values?

**正确答案**：C) DECIMAL

### CHAR(M)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE DATABASE s7_practice
 CHARACTER SET utf8mb4
 COLLATE utf8mb4_0900_ai_ci
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`1. Class excercise question SELECT with WHERE.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 5. Find students enrolled in March 2024
> 16. Find students who are NOT Chinese nationals
> 17. Show courses with exactly 60 course hours
> 18. List instructors whose names contain 'Wang'
> 19. Find students born in the 1990s
> 20. Show courses that cost between 2500 and 4000 RMB
> 21. Find students with missing WeChat ID (NULL values)
> 22. List instructors with salary not equal to 25000
> 23. Show students enrolled on weekends (Saturday or Sunday)
> 24. Find courses with 'Intermediate' in the name AND B1 level
> 25. List students who are either French OR at C1 level
> Advanced Questions (26-35)
> 26. Find students with Chinese nationality born in May
> 27. Show courses starting in March with capacity over 15 students
> 28. List instructors hired in the last quarter of 2023
> 29. Find students whose phone numbers start with '+86-138'
> 30. Show courses that are A1 level AND active AND cost less than 3000
> 31. Find students born on weekdays (Monday to Friday)
> 32. Show courses with odd-numbered capacity
> 33. List instructors with salary ending in '000'
> 34. Find students with ID numbers exactly 18 characters long
> 35. Show courses that don't have 'Beginner' in the name

**题目（中文翻译）**

> 5. 查找 2024 年 3 月入学的学生 16. 查找非中国公民的学生 17. 显示正好 60 学时的课程 18. 列出姓名中包含“Wang”的讲师 19. 查找 1990 年代出生的学生 20. 显示费用在 2500 到 4000 人民币之间的课程 21. Find students with missing WeChat ID (NULL values) 22. 列出工资不等于 25000 的讲师 23.显示周末（周六或周日）注册的学生 24. 查找名称中带有“Intermediate”且 B1 级别的课程 25. 列出法语或 C1 级别的学生 高级问题 (26-35) 26. 查找 5 月出生的中国籍学生 27. 显示 3 月份开始且容量超过 15 名学生的课程 28. 列出 2023 年最后一个季度聘用的讲师 29. 查找电话号码以'+86-138' 30. 显示 A1 级别且有效且费用低于 3000 的课程 31. 查找工作日（周一至周五）出生的学生 32. 显示奇数容量的课程 33. 列出薪资以 '000' 结尾的教师 34. 查找 ID 号恰好为 18 个字符长的学生 35. 显示名称中不包含“初学者”的课程

**参考答案**（SQL 原样）

```sql
SELECT full_name, enrollment_date
FROM Students
WHERE enrollment_date BETWEEN '2024-03-01' AND '2024-03-31';
DIY Questions
SQL SELECT & WHERE Practice Questions
Basic Questions (1-15)
Find all Chinese students
Show names and contact info of female students
Find courses with fees more than 3000 RMB
List French instructors with salary above 20000
Find students enrolled in March 2024
Find all active courses starting in March 2024
Show students at B1 level or higher
List instructors hired in 2023
Find courses with capacity between 10 and 20 students
Show Chinese students born after 2000
Find students whose names start with 'Li'
List courses that are either A1 level or have fees less than 3000
Show inactive instructors or those with salary below 20000
Find students with WeChat ID containing '88'
List courses ending before July 2024
Intermediate Questions (16-25)
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 22 题（题干选项 + 正确答案）

**题目（英文原文）**

> 22. What data type would be most appropriate for storing student names?
> A) INT
> B) VARCHAR
> C) DATE
> D) BOOLEAN

**题目（中文翻译）**

> 22. What data type would be most appropriate for storing student names? A) INT B) VARCHAR C) DATE D) BOOLEAN

**正确答案**：B) VARCHAR

### VARCHAR(M)

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 22 题（题干选项 + 正确答案）

**题目（英文原文）**

> 22. What data type would be most appropriate for storing student names?
> A) INT
> B) VARCHAR
> C) DATE
> D) BOOLEAN

**题目（中文翻译）**

> 22. What data type would be most appropriate for storing student names? A) INT B) VARCHAR C) DATE D) BOOLEAN

**正确答案**：B) VARCHAR

### BLOB

- 出处：`DDL.pdf`，第 17 页（完整知识点块）

**课件原文**

> Common String Types
> 17
> CHAR(M) − A ﬁxed-length string between 1 and 255 characters in
> length (for example CHAR(5)), right-padded with spaces to the specified
> length when stored. Defining a length is not required, but the default is
> 1.
> VARCHAR(M) − A variable-length string between 1 and 255 characters
> in length. For example, VARCHAR(25). You must define a length when
> creating a VARCHAR field.
> BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters.
> BLOBs are "Binary Large Objects" and are used to store large amounts
> of binary data, such as images or other types of files. Fields defined as
> TEXT also hold large amounts of data. The difference between the two
> is that the sorts and comparisons on the stored data are case sensitive
> on BLOBs and are not case sensitive in TEXT fields. You do not specify a
> length with BLOB or TEXT.
> Common String
> Types
> BLOB or TEXT
> VARCHAR(M)
> CHAR(M)
> ENUM

**中文翻译**

> Common String Types 17 CHAR(M) − A ﬁxed-length string between 1 and 255 characters in length (for example CHAR(5)), right-padded with spaces to the specified length when stored. Defining a length is not required, but the default is 1. VARCHAR(M) − A variable-length string between 1 and 255 characters in length. For example, VARCHAR(25). You must define a length when creating a VARCHAR field. BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters. BLOBs are "Binary Large Objects" and are used to store large amounts of binary data, such as images or other types of files. Fields defined as TEXT also hold large amounts of data. The difference between the two is that the sorts and comparisons on the stored data are case sensitive on BLOBs and are not case sensitive in TEXT fields. You do not specify a length with BLOB or TEXT. Common String Types BLOB or TEXT VARCHAR(M) CHAR(M) ENUM

### TEXT

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`DDL.pdf`，第 17 页（完整知识点块）

**课件原文**

> Common String Types
> 17
> CHAR(M) − A ﬁxed-length string between 1 and 255 characters in
> length (for example CHAR(5)), right-padded with spaces to the specified
> length when stored. Defining a length is not required, but the default is
> 1.
> VARCHAR(M) − A variable-length string between 1 and 255 characters
> in length. For example, VARCHAR(25). You must define a length when
> creating a VARCHAR field.
> BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters.
> BLOBs are "Binary Large Objects" and are used to store large amounts
> of binary data, such as images or other types of files. Fields defined as
> TEXT also hold large amounts of data. The difference between the two
> is that the sorts and comparisons on the stored data are case sensitive
> on BLOBs and are not case sensitive in TEXT fields. You do not specify a
> length with BLOB or TEXT.
> Common String
> Types
> BLOB or TEXT
> VARCHAR(M)
> CHAR(M)
> ENUM

**中文翻译**

> Common String Types 17 CHAR(M) − A ﬁxed-length string between 1 and 255 characters in length (for example CHAR(5)), right-padded with spaces to the specified length when stored. Defining a length is not required, but the default is 1. VARCHAR(M) − A variable-length string between 1 and 255 characters in length. For example, VARCHAR(25). You must define a length when creating a VARCHAR field. BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters. BLOBs are "Binary Large Objects" and are used to store large amounts of binary data, such as images or other types of files. Fields defined as TEXT also hold large amounts of data. The difference between the two is that the sorts and comparisons on the stored data are case sensitive on BLOBs and are not case sensitive in TEXT fields. You do not specify a length with BLOB or TEXT. Common String Types BLOB or TEXT VARCHAR(M) CHAR(M) ENUM

### ENUM('a','b',...)

- 出处：`DDL.pdf`，第 17 页（完整知识点块）

**课件原文**

> Common String Types
> 17
> CHAR(M) − A ﬁxed-length string between 1 and 255 characters in
> length (for example CHAR(5)), right-padded with spaces to the specified
> length when stored. Defining a length is not required, but the default is
> 1.
> VARCHAR(M) − A variable-length string between 1 and 255 characters
> in length. For example, VARCHAR(25). You must define a length when
> creating a VARCHAR field.
> BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters.
> BLOBs are "Binary Large Objects" and are used to store large amounts
> of binary data, such as images or other types of files. Fields defined as
> TEXT also hold large amounts of data. The difference between the two
> is that the sorts and comparisons on the stored data are case sensitive
> on BLOBs and are not case sensitive in TEXT fields. You do not specify a
> length with BLOB or TEXT.
> Common String
> Types
> BLOB or TEXT
> VARCHAR(M)
> CHAR(M)
> ENUM

**中文翻译**

> Common String Types 17 CHAR(M) − A ﬁxed-length string between 1 and 255 characters in length (for example CHAR(5)), right-padded with spaces to the specified length when stored. Defining a length is not required, but the default is 1. VARCHAR(M) − A variable-length string between 1 and 255 characters in length. For example, VARCHAR(25). You must define a length when creating a VARCHAR field. BLOB or TEXT − A ﬁeld with a maximum length of 65535 characters. BLOBs are "Binary Large Objects" and are used to store large amounts of binary data, such as images or other types of files. Fields defined as TEXT also hold large amounts of data. The difference between the two is that the sorts and comparisons on the stored data are case sensitive on BLOBs and are not case sensitive in TEXT fields. You do not specify a length with BLOB or TEXT. Common String Types BLOB or TEXT VARCHAR(M) CHAR(M) ENUM

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
SQL Script copy:
-- Create Database
CREATE DATABASE FCI_Institute;
USE FCI_Institute;
-- Table 1: Students information
CREATE TABLE Students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
gender ENUM('Male', 'Female'),
date_of_birth DATE,
nationality VARCHAR(50),
id_number VARCHAR(18) UNIQUE,
wechat_id VARCHAR(50),
phone_number VARCHAR(20),
enrollment_date DATE,
current_level ENUM('A1', 'A2', 'B1', 'B2', 'C1')
);
-- Table 2: Courses information
CREATE TABLE Courses (
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_name VARCHAR(100) NOT NULL,
language_level ENUM('A1', 'A2', 'B1', 'B2', 'C1'),
course_hours INT,
fee_amount DECIMAL(10,2),
start_date DATE,
end_date DATE,
schedule_info VARCHAR(100),
max_capacity INT,
is_active BOOLEAN DEFAULT TRUE
);
-- Table 3: Instructors information
CREATE TABLE Instructors (
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
employee_code VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
nationality VARCHAR(50),
specialization VARCHAR(100),
hire_date DATE,
phone_number VARCHAR(20),
email VARCHAR(100),
monthly_salary DECIMAL(10,2), …
```

### DATE

- 出处：`S7_practice_db.sql`（练习脚本，无页码）

```sql
CREATE TABLE customers_raw (
 customer_id INT PRIMARY KEY,
 full_name VARCHAR(60),
 email VARCHAR(80),
 city VARCHAR(40),
 phone VARCHAR(25),
 signup_date VARCHAR(20), -- text! mostly DD/MM/YYYY
 last_login_unix INT -- Unix timestamp (seconds since 1970-01-01 UTC)
)
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 6 页（完整知识点块）

**课件原文**

> Breakdown of SQL Branches
> Organization 组织
> Common CommandsPurposeBranch
> INSERT, UPDATE, DELETEModify, insert, or delete data
> within a table.DML (Data Manipulation Language)
> SELECTRetrieve data from the
> database.
> DQL (Data Query Language)
> CREATE, ALTER, DROPDefine or modify database
> structures (e.g., tables,
> indexes).
> DDL (Data Definition
> Language)

**中文翻译**

> SQL 分支细分 组织 组织 常用命令 目的 分支 INSERT, UPDATE, DELETEModify, insert, or delete data within a table.DML (Data Manipulation Language) SELECT 从数据库中检索数据。 DQL（数据查询语言）CREATE, ALTER, DROPDefine or modify database 结构（例如表、索引）。 DDL（数据定义语言）

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 17 题（题干选项 + 正确答案）

**题目（英文原文）**

> 17. Which key uniquely identifies each record in a table?
> A) Foreign key
> B) Primary key
> C) Candidate key
> D) Alternate key

**题目（中文翻译）**

> 17. 哪个键唯一标识表中的每条记录？ A) Foreign key B) Primary key C) Candidate key D) Alternate key

**正确答案**：B) Primary key

### DATETIME

- 出处：`DDL.pdf`，第 19 页（完整知识点块）

**课件原文**

> Common Date and Time Types
> 19
> DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999-
> 12-31. For example, December 30th, 1973 would be stored as 1973-12-
> 30.
> DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS
> format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For
> example, 3:30 in the afternoon on December 30th, 1973 would be
> stored as 1973-12-30 15:30:00.
> TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and
> sometime in 2037. This looks like the previous DATETIME format, only
> without the hyphens between numbers; 3:30 in the afternoon on
> December 30th, 1973, would be stored as 19731230153000 (
> YYYYMMDDHHMMSS ).
> Common Date
> and Time Types TIMESTAMP
> DATETIME
> DATE
> TIME
> YEAR(M)

**中文翻译**

> Common Date and Time Types 19 DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999- 12-31. For example, December 30th, 1973 would be stored as 1973-12- 30. DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For example, 3:30 in the afternoon on December 30th, 1973 would be stored as 1973-12-30 15:30:00. TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and sometime in 2037. This looks like the previous DATETIME format, only without the hyphens between numbers; 3:30 in the afternoon on December 30th, 1973, would be stored as 19731230153000 ( YYYYMMDDHHMMSS ). Common Date and Time Types TIMESTAMP DATETIME DATE TIME YEAR(M)

### TIMESTAMP

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp
 FROM tags
 RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings
 GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated
 ON tags.movieId = most_rated.movieId
```

- 出处：`DDL.pdf`，第 19 页（完整知识点块）

**课件原文**

> Common Date and Time Types
> 19
> DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999-
> 12-31. For example, December 30th, 1973 would be stored as 1973-12-
> 30.
> DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS
> format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For
> example, 3:30 in the afternoon on December 30th, 1973 would be
> stored as 1973-12-30 15:30:00.
> TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and
> sometime in 2037. This looks like the previous DATETIME format, only
> without the hyphens between numbers; 3:30 in the afternoon on
> December 30th, 1973, would be stored as 19731230153000 (
> YYYYMMDDHHMMSS ).
> Common Date
> and Time Types TIMESTAMP
> DATETIME
> DATE
> TIME
> YEAR(M)

**中文翻译**

> Common Date and Time Types 19 DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999- 12-31. For example, December 30th, 1973 would be stored as 1973-12- 30. DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For example, 3:30 in the afternoon on December 30th, 1973 would be stored as 1973-12-30 15:30:00. TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and sometime in 2037. This looks like the previous DATETIME format, only without the hyphens between numbers; 3:30 in the afternoon on December 30th, 1973, would be stored as 19731230153000 ( YYYYMMDDHHMMSS ). Common Date and Time Types TIMESTAMP DATETIME DATE TIME YEAR(M)

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 36 题（题干选项 + 正确答案）

**题目（英文原文）**

> 36. What will: SELECT CURDATE() return?
> A) Current time
> B) Current date
> C) Current timestamp
> D) Current year

**题目（中文翻译）**

> 36. What will: SELECT CURDATE() return? A) Current time B) Current date C) Current timestamp D) Current year

**正确答案**：B) Current date

### TIME

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT most_rated.movieId, Nb_ratings, tag, userId, timestamp
 FROM tags
 RIGHT JOIN (SELECT movieId, COUNT(rating) AS Nb_ratings FROM ratings
 GROUP BY movieId ORDER BY Nb_ratings DESC LIMIT 5) AS most_rated
 ON tags.movieId = most_rated.movieId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 17 页（完整知识点块）

**课件原文**

> DML - Data Manipulation Language
> 17
> MySQL JOINS are used with SELECT
> statement. It is used to retrieve data from
> multiple tables. It is performed whenever
> you need to fetch records from two or more
> tables.
> There are three types of MySQL
> joins:
> 1. MySQL INNER JOIN (or sometimes called
> simple join)
> 2. MySQL LEFT OUTER JOIN (or sometimes
> called LEFT JOIN)
> 3. MySQL RIGHT OUTER JOIN (or
> sometimes called RIGHT JOIN)
> MySQL
> joins
> MySQL RIGHT OUTER JOIN
> MySQL LEFT OUTER JOIN
> MySQL INNER JOIN

**中文翻译**

> DML - 数据操作语言 17 MySQL JOINS 与 SELECT 语句一起使用。它用于从多个表中检索数据。每当您需要从两个或多个表中获取记录时就会执行它。 MySQL 连接共有三种类型： 1. MySQL INNER JOIN (or sometimes called simple join) 2. MySQL LEFT OUTER JOIN (or sometimes called LEFT JOIN) 3. MySQL RIGHT OUTER JOIN (or sometimes called RIGHT JOIN) MySQL joins MySQL RIGHT OUTER JOIN MySQL LEFT OUTER JOIN MySQL INNER JOIN

- 出处：`Group Activity 2 – Design to SQL Workshop(1).docx`（练习题文档：场景说明）

**原文**

> Group Activity 2 – Build the FCI Database (Simple SQL)
> Case: Sino-French International Education Center (FCI), Shanghai
> Chapter: Building Tables with SQL
> Format: Team activity (5 students)
> Time: 45 minutes
> SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES
> Not yet: SELECT, JOIN, UPDATE, DELETE
> Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys)
> Output: teamname_activity2.sql + this sheet filled in
> Rule: You do not see the template file until Part H. Build first, compare later.
> Part A – Review Your Design Sheet
> Open your Group Activity 1 design sheet. As a team, look at it and answer:
> A1. How many tables does your design have? ______
> A2. Read each table aloud. Does every table have:
> A3. Which table is your most important one? (usually Students, Courses, or the enrollment table)
> Part B – Create the Database
> B1. Type and run this:
> sql
> CREATE DATABASE FCI_Institute;
> USE FCI_Institute;
> B2. Did it run without error? ☐ Yes ☐ No — write the error: ______________
> Part C – List Your Tables in Order
> If a table uses an ID from another table, the other table must be created first.
> Write your t …

**中文翻译**

> Group Activity 2 – Build the FCI Database (Simple SQL) 案例：上海中法国际教育中心 (FCI) 章节：用 SQL 建表 格式：团队活动（5 名学生） 时间：45 分钟 SQL you will use: CREATE DATABASE, USE, CREATE TABLE, ALTER TABLE (only to fix mistakes), INSERT INTO ... VALUES Not yet: SELECT, JOIN, UPDATE, DELETE Input: Your team's design sheet from the Group Activity 1 exercise (entities, columns, keys) 输出：teamname_activity2.sql + 此表填写 规则：直到 H 部分才能看到模板文件。先构建，稍后比较。 A 部分 - 检查您的设计表 Open your Group Activity 1 design sheet. As a team, look at it and answer: A1。您的设计有多少张桌子？ ______ A2。大声朗读每张表格。每个表是否都有：A3. Which table is your most important one? (usually Students, Courses, or the enrollment table) B 部分 – 创建数据库 B1。输入并运行：sql CREATE DATABASE FCI_Institute; USE FCI_Institute; B2。运行没有错误吗？是 否 — 写出错误：______________ C 部分 – 按顺序列出表 If a table uses an ID from another table, the other table must be created first. 按照创建表的顺序编写表： D 部分 – 选择类型和键 仅使用这些简单类型： 每个表都需要： □ 主键 □ One UNIQUE column (like student_code) □ 列名中没有空格 Example shape (use your own table names and columns): CREATE TABLE Students ( student_id int, student_code varchar(20), full_name varchar(100), nationality varchar(50), phone_number varchar(20), current_level varchar(5), PRIMARY KEY (student_id) …

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 36 题（题干选项 + 正确答案）

**题目（英文原文）**

> 36. What will: SELECT CURDATE() return?
> A) Current time
> B) Current date
> C) Current timestamp
> D) Current year

**题目（中文翻译）**

> 36. What will: SELECT CURDATE() return? A) Current time B) Current date C) Current timestamp D) Current year

**正确答案**：B) Current date

### YEAR

- 出处：`DDL.pdf`，第 19 页（完整知识点块）

**课件原文**

> Common Date and Time Types
> 19
> DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999-
> 12-31. For example, December 30th, 1973 would be stored as 1973-12-
> 30.
> DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS
> format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For
> example, 3:30 in the afternoon on December 30th, 1973 would be
> stored as 1973-12-30 15:30:00.
> TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and
> sometime in 2037. This looks like the previous DATETIME format, only
> without the hyphens between numbers; 3:30 in the afternoon on
> December 30th, 1973, would be stored as 19731230153000 (
> YYYYMMDDHHMMSS ).
> Common Date
> and Time Types TIMESTAMP
> DATETIME
> DATE
> TIME
> YEAR(M)

**中文翻译**

> Common Date and Time Types 19 DATE − A date in YYYY-MM-DD format, between 1000-01-01 and 9999- 12-31. For example, December 30th, 1973 would be stored as 1973-12- 30. DATETIME − A date and Ɵme combinaƟon in YYYY-MM-DD HH:MM:SS format, between 1000-01-01 00:00:00 and 9999-12-31 23:59:59. For example, 3:30 in the afternoon on December 30th, 1973 would be stored as 1973-12-30 15:30:00. TIMESTAMP − A Ɵmestamp between midnight, January 1st, 1970 and sometime in 2037. This looks like the previous DATETIME format, only without the hyphens between numbers; 3:30 in the afternoon on December 30th, 1973, would be stored as 19731230153000 ( YYYYMMDDHHMMSS ). Common Date and Time Types TIMESTAMP DATETIME DATE TIME YEAR(M)

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 36 题（题干选项 + 正确答案）

**题目（英文原文）**

> 36. What will: SELECT CURDATE() return?
> A) Current time
> B) Current date
> C) Current timestamp
> D) Current year

**题目（中文翻译）**

> 36. What will: SELECT CURDATE() return? A) Current time B) Current date C) Current timestamp D) Current year

**正确答案**：B) Current date

## 15. 其他语法元素

### NULL 字面量

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT Playlist.Name, Playlist.PlaylistId, PlaylistTrack.TrackId
FROM Playlist
LEFT JOIN PlaylistTrack
ON Playlist.PlaylistId = PlaylistTrack.PlaylistId
WHERE PlaylistTrack.TrackId IS NULL
```

- 出处：`DDL.pdf`，第 18 页（完整知识点块）

**课件原文**

> Common String Types
> 18
> ENUM − An enumeration, which is a fancy term for list. When defining
> an ENUM, you are creating a list of items from which the value must be
> selected (or it can be NULL). For example, if you wanted your field to
> contain "A" or "B" or "C", you would define your ENUM as ENUM ('A',
> 'B', 'C') and only those values (or NULL) could ever populate that field.
> Common String
> Types
> BLOB or TEXT
> VARCHAR(M)
> CHAR(M)
> ENUM

**中文翻译**

> Common String Types 18 ENUM − An enumeration, which is a fancy term for list. When defining an ENUM, you are creating a list of items from which the value must be selected (or it can be NULL). For example, if you wanted your field to contain "A" or "B" or "C", you would define your ENUM as ENUM ('A', 'B', 'C') and only those values (or NULL) could ever populate that field. Common String Types BLOB or TEXT VARCHAR(M) CHAR(M) ENUM

- 出处：`1. Class excercise question DML.docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> 7. Insert student with missing contact info:
> Student Code: STU2024008
> Name: Zhang Min
> Gender: Female
> Nationality: Chinese
> Level: B2
> Leave WeChat and Phone as NULL

**题目（中文翻译）**

> 7. Insert student with missing contact info: Student Code: STU2024008 Name: Zhang Min Gender: Female Nationality: Chinese Level: B2 Leave WeChat and Phone as NULL


- 该题未在题目块内嵌 SQL，完整参考解答见文档文末 Part 参考答案汇总。

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 23 题（题干选项 + 正确答案）

**题目（英文原文）**

> 23. Which constraint ensures a column cannot have NULL values?
> A) UNIQUE
> B) NOT NULL
> C) PRIMARY KEY
> D) CHECK

**题目（中文翻译）**

> 23. 哪个约束确保列不能有 NULL 值？ A) UNIQUE B) NOT NULL C) PRIMARY KEY D) 检查

**正确答案**：B) NOT NULL

### -- 单行注释

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT A.AlbumId, Album.Title, Ar.Name -- <- (2) Select this
FROM Album AS A INNER JOIN Artist AS Ar ON A.ArtistId = Ar.ArtistId
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 11 页（完整知识点块）

**课件原文**

> sub-queries in SQL
> Organization 组
> 织
> Step 1: Create Two Tables
> -- Create Employees table
> CREATE TABLE Employees (
> employee_id INT PRIMARY KEY,
> name VARCHAR(50),
> department_id INT,
> salary DECIMAL(10,2)
> );
> -- Create Departments table
> CREATE TABLE Departments (
> department_id INT PRIMARY KEY,
> department_name VARCHAR(50),
> budget DECIMAL(12,2)
> );
> Step 2: Insert Sample Data
> -- Insert into Departments
> INSERT INTO Departments VALUES
> (1, 'IT', 100000),
> (2, 'Sales', 80000),
> (3, 'HR', 60000);
> -- Insert into Employees
> INSERT INTO Employees VALUES
> (1, 'Alice Johnson', 1, 75000),
> (2, 'Bob Smith', 1, 82000),
> (3, 'Carol Davis', 2, 65000),
> (4, 'David Wilson', 2, 58000),
> (5, 'Eva Brown', 3, 55000),
> (6, 'Frank Miller', 1, 90000);
> Step 3: Subquery Examples
> Example 1: Subquery in WHERE
> clause (Single Value)
> Find employees who earn more than
> the average salary
> SELECT name, salary
> FROM Employees
> WHERE salary > (SELECT AVG(salary)
> FROM Employees);
> Example 2: Subquery with IN operator (Multiple
> Values)
> Find employees in departments with budget over
> $70,000
> SELECT name, department_id
> FROM Employees
> WHERE department_id IN (
> SELECT department_id
> FROM Departments
> WHERE budget > 70000 );

**中文翻译**

> SQL 组织组织中的子查询第 1 步：创建两个表 -- Create Employees table CREATE TABLE Employees ( employee_id INT PRIMARY KEY, name VARCHAR(50), department_id INT, salary DECIMAL(10,2) ); -- Create Departments table CREATE TABLE Departments ( department_id INT PRIMARY KEY, department_name VARCHAR(50), budget DECIMAL(12,2) );步骤 2：插入样本数据 -- Insert into Departments INSERT INTO Departments VALUES (1, 'IT', 100000), (2, 'Sales', 80000), (3, 'HR', 60000); -- Insert into Employees 插入员工值 (1, 'Alice Johnson', 1, 75000), (2, 'Bob Smith', 1, 82000), (3, 'Carol Davis', 2, 65000), (4, 'David Wilson', 2, 58000), (5, 'Eva Brown', 3, 55000), (6, '弗兰克·米勒', 1, 90000);步骤 3：子查询示例 示例 1：WHERE 子句中的子查询（单值） 查找收入高于平均工资的员工 SELECT name, salary FROM 员工 WHERE salary > (SELECT AVG(salary) FROM Employees); Example 2: Subquery with IN operator (Multiple Values) 查找预算超过 70,000 美元的部门中的员工 SELECT name, department_id FROM 员工 WHERE department_id IN ( SELECT department_id FROM 部门WHERE budget > 70000 );

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档：参考答案汇总 / 建表脚本）


**参考答案 / 脚本**

```sql
Part 1:
-- Q1 Solution
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
-- Q2 Solution
SELECT course_code, course_name
FROM Courses
WHERE course_id IN (SELECT DISTINCT course_id FROM Course_Assignments);
-- Q3 Solution
SELECT
full_name,
enrollment_date,
(SELECT AVG(enrollment_date) FROM Students) as avg_enrollment_date
FROM Students;
-- Q4 Solution
SELECT DISTINCT s.full_name, ca.attendance_rate
FROM Students s, Course_Assignments ca
WHERE s.student_id = ca.student_id
AND ca.attendance_rate > (SELECT AVG(attendance_rate) FROM Course_Assignments);
-- Q5 Solution
SELECT employee_code, full_name
FROM Instructors
WHERE instructor_id NOT IN (SELECT DISTINCT instructor_id FROM Course_Assignments WHERE instructor_id IS NOT NULL);
-- Q6 Solution
SELECT student_code, full_name
FROM Students s
WHERE EXISTS (
SELECT 1
FROM Course_Assignments ca
WHERE ca.student_id = s.student_id
AND ca.final_grade > 85
);
-- Q7 Solution
SELECT course_code, course_name, fee_amount
FROM Courses
WHERE fee_amount = (SELECT MAX(fee_amount) FROM Courses);
-- Q8 Solution
SELECT full_name
FROM Students
WHERE student_id IN (
SELECT stude …
```

### /* ... */ 多行注释

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
/*Did you see what's going on? Your query first performs a JOIN to form a table
then retrieves the data you have asked for in the SELECT clause */
SELECT * FROM Album
```

### 表别名 / 列别名

- 出处：`Practice 2 - Session 8 Solutions.sql`（练习脚本，无页码）

```sql
SELECT PlaylistId, COUNT(TrackId) AS Nb_Track
FROM PlaylistTrack
GROUP BY PlaylistId
ORDER BY Nb_Track DESC
```

- 出处：`Advanced-Data Manipulation 1.pdf`，第 2 页（完整知识点块）

**课件原文**

> Contents
> Organization 组织
> 1. Combining and casting data
> 2. Subqueries
> 3. Introduction to JOINS
> 4. Step-by-step approach to writing advanced
> subqueries
> Lab work 2
> Reference: Harrington, J.L. 2016. Relational Database Design
> and Implementation. 4th Edition.
> Purchase 购买：https://shop.elsevier.com/books/relational-
> database-design-and-implementation/harrington/978-0-12-
> 804399-8

**中文翻译**

> Contents 组织 组织 1. 组合和转换数据 2. 子查询 3. JOINS 简介 4. 编写高级 subqueries 实验室工作的分步方法 2 参考资料：Harrington, J.L. 2016。关系数据库设计和实现。第四版。购买购买：https://shop.elsevier.com/books/relational-database-design-and-implementation/harrington/978-0-12-804399-8

- 出处：`1. Class excercise nested queries (Q&A).docx`（练习题文档，题目 + 参考答案）

**题目（英文原文）**

> Question 1: Single-Value Subquery
> Task: Find students who enrolled after the earliest enrollment date in the system.
> Expected Output: Student codes, names, and enrollment dates of students who enrolled after the very first student.

**题目（中文翻译）**

> 问题 1：单值子查询 Task: Find students who enrolled after the earliest enrollment date in the system. 预期输出：在第一个学生之后注册的学生的学生代码、姓名和注册日期。

**参考答案**（SQL 原样）

```sql
SELECT student_code, full_name, enrollment_date
FROM Students
WHERE enrollment_date > (SELECT MIN(enrollment_date) FROM Students);
```

- 出处：`Question_with_Answers-2025mid_term_SET_A(updated).docx`，第 1 题（题干选项 + 正确答案）

**题目（英文原文）**

> 1. What does DBMS stand for?
> A) Data Basic Management System
> B) Database Management Systems
> C) Digital Business Management System
> D) Data Batch Management Service

**题目（中文翻译）**

> 1. DBMS 代表什么？ A) 数据基础管理系统 B) 数据库管理系统 C) 数字业务管理系统 D) 数据批量管理服务

**正确答案**：B) Database Management Systems

### SCHEMAS 面板刷新

- 课件/资料中未扫描到代码或题目。Workbench 执行 DDL 后刷新面板；非 SQL 关键字。

---
**统计**：共 158 个条目；1 个在可见资料中无对应代码 / 题目（课件概念提及）。