/*
 * 课程全部关键字 / 命令 / 函数综合演示脚本
 * 目标：把 MySQL关键字清单.md 里出现过的语法元素放到一条连续的学生选课成绩项目里。
 * 说明：
 * 1. 脚本按 DDL → 约束 → 样例数据 → DML → DQL → 连接 → 子查询 → 函数 → 事务/权限 的顺序阅读。
 * 2. MySQL 不直接支持 FULL OUTER JOIN、MERGE、LOCK TABLE、EXPLAIN PLAN，脚本中保留课程名称注释，并给出 MySQL 等价写法。
 * 3. 本脚本用于课堂讲解和对照检索；部分函数结果会随运行时间、当前用户和数据库环境变化。
 */

-- ============================================================
-- 1. 数据库、字符集、排序规则、表结构与索引（DDL）
-- ============================================================

DROP DATABASE IF EXISTS school_demo;

CREATE DATABASE school_demo
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE school_demo;

DROP TABLE IF EXISTS enrollment;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS scratch_log;

CREATE TABLE department (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(60) NOT NULL,
  budget DECIMAL(10, 2),
  established_year YEAR,
  note TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE student (
  student_id INT AUTO_INCREMENT,
  student_name VARCHAR(60) CHARACTER SET utf8mb4 NOT NULL,
  nickname VARCHAR(30),
  student_code CHAR(10),
  email VARCHAR(80) UNIQUE,
  gender ENUM('F', 'M', 'O'),
  birth_year YEAR,
  score FLOAT,
  gpa DOUBLE,
  tuition DECIMAL(10, 2) DEFAULT 0.00,
  city VARCHAR(40),
  phone VARCHAR(20),
  mentor_id INT,
  bonus DECIMAL(10, 2) DEFAULT 0,
  profile TEXT,
  profile_photo BLOB,
  enrollment_date DATE,
  class_time TIME,
  last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  department_id INT,
  PRIMARY KEY (student_id),
  CONSTRAINT fk_student_department
    FOREIGN KEY (department_id) REFERENCES department(department_id),
  CONSTRAINT fk_student_mentor
    FOREIGN KEY (mentor_id) REFERENCES student(student_id),
  CONSTRAINT chk_student_score
    CHECK (score IS NULL OR score BETWEEN 0 AND 100),
  CONSTRAINT chk_student_tuition
    CHECK (tuition IS NULL OR tuition >= 0)
);

CREATE INDEX idx_student_city ON student(city);

ALTER TABLE student
  ADD COLUMN nickname_comment_demo VARCHAR(30) NULL COMMENT '学生昵称演示列';

ALTER TABLE student COMMENT = '学生信息表，包含成绩、联系方式、导师和专业信息';

CREATE TABLE course (
  course_code CHAR(10) PRIMARY KEY,
  course_name VARCHAR(80) NOT NULL,
  credits INT,
  capacity INT
);

CREATE TABLE enrollment (
  enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT NOT NULL,
  course_code CHAR(10) NOT NULL,
  score DECIMAL(5, 2) DEFAULT 0.00,
  enrolled_at DATETIME,
  FOREIGN KEY (student_id) REFERENCES student(student_id),
  FOREIGN KEY (course_code) REFERENCES course(course_code),
  UNIQUE (student_id, course_code)
);

CREATE TABLE account (
  account_id INT PRIMARY KEY,
  balance DECIMAL(10, 2) NOT NULL CHECK (balance >= 0)
);

CREATE TABLE scratch_log (
  log_id INT,
  message VARCHAR(100)
);

-- ============================================================
-- 2. 样例数据（INSERT INTO / VALUES / DEFAULT / NULL 字面量）
-- ============================================================

INSERT INTO department (department_id, department_name, budget, established_year, note)
VALUES
  (1, 'Computer Science', 120000.00, 2018, 'Engineering and databases'),
  (2, 'Mathematics', 80000.00, 2015, 'Discrete math and statistics');

INSERT INTO student (
  student_id, student_name, nickname, student_code, email, gender, birth_year,
  score, gpa, tuition, city, phone, mentor_id, bonus, profile,
  profile_photo, enrollment_date, class_time, department_id
)
VALUES
  (1, 'Alice Chen', 'Ali', 'S001', 'alice@example.com', 'F', 2004,
   88.5, 3.72, 5200.00, 'Beijing', '138-1234-5678', NULL, 500.00, 'Alice likes databases',
   NULL, '2025-03-01', '14:30:00', 1),
  (2, 'Bob Wang', 'Bob', 'S002', NULL, 'M', 2003,
   72.0, 3.10, 4800.00, 'Tianjin', '139-9876-5432', 1, 0, 'Bob likes math',
   NULL, '2025-03-02', '10:00:00', 2),
  (3, 'Carol Li', 'Caro', 'S003', 'carol@example.com', 'O', 2005,
   95.2, 3.88, 5500.00, 'Harbin', NULL, 1, 0, 'Carol likes algorithms',
   NULL, '2025-03-03', '09:30:00', 1),
  (4, 'David Zhao', 'Dave', 'S004', 'david@example.com', 'M', 2004,
   58.0, 2.50, 4600.00, 'Online', '137-1111-2222', 2, NULL, 'David reviews exercises',
   NULL, '2025-03-04', '15:00:00', 2);

INSERT INTO course (course_code, course_name, credits, capacity)
VALUES
  ('CS101', 'Database Systems', 3, 40),
  ('MA101', 'Discrete Math', 3, 35);

INSERT INTO enrollment (student_id, course_code, score, enrolled_at)
VALUES
  (1, 'CS101', 90.00, '2025-03-01 14:30:00'),
  (1, 'MA101', 85.00, '2025-03-01 14:35:00'),
  (2, 'MA101', 78.00, '2025-03-02 10:10:00'),
  (3, 'CS101', 96.00, '2025-03-03 09:40:00'),
  (4, 'CS101', NULL, '2025-03-04 15:10:00');

INSERT INTO account (account_id, balance)
VALUES (1, 100.00), (2, 100.00);

INSERT INTO scratch_log (log_id, message)
VALUES (1, 'before truncate');

-- MERGE 是其他数据库中的 UPSERT 写法；MySQL 用 INSERT ... ON DUPLICATE KEY UPDATE 表达“有则更新、无则插入”。
INSERT INTO student (student_id, student_name, email, department_id)
VALUES (1, 'Alice Chen', 'alice.chen@example.com', 1)
ON DUPLICATE KEY UPDATE
  student_name = VALUES(student_name),
  email = VALUES(email);

-- UPDATE / SET：修改已有行；WHERE 定位要修改的行。
UPDATE student
SET tuition = tuition + 100,
    city = 'Beijing'
WHERE student_id = 4 AND city = 'Online';

-- DELETE：删除满足条件的行，不是清空整表。
DELETE FROM enrollment
WHERE score IS NULL;

-- TRUNCATE：DDL 清空整表记录；RENAME：重命名表。
TRUNCATE TABLE scratch_log;
RENAME TABLE scratch_log TO demo_log;

-- ============================================================
-- 3. 存储过程、锁表、执行计划（课程 DML 周边语法）
-- ============================================================

DROP PROCEDURE IF EXISTS update_student_email;

DELIMITER //

CREATE PROCEDURE update_student_email(IN p_student_id INT, IN p_email VARCHAR(80))
BEGIN
  UPDATE student
  SET email = p_email
  WHERE student_id = p_student_id;
END //

DELIMITER ;

-- CALL：调用存储过程并传入参数。
CALL update_student_email(2, 'bob.wang@example.com');

-- 课程材料写作 LOCK TABLE；MySQL 实际语法为 LOCK TABLES。
LOCK TABLES student READ;
UNLOCK TABLES;

-- 课程材料写作 EXPLAIN PLAN；MySQL 中用 EXPLAIN SELECT 展示执行计划。
EXPLAIN SELECT student_name
FROM student
WHERE student_id = 1;

-- ============================================================
-- 4. 基础查询、比较/逻辑运算符、排序和行数限制
-- ============================================================

SELECT
  student_id,
  student_name AS name,
  email,
  score,
  city,
  score + 10 AS score_plus_10,
  score - 10 AS score_minus_10,
  score * 2 AS score_double,
  score / 10 AS score_tenth,
  10 DIV 3 AS integer_division,
  MOD(7, 3) AS remainder_mod,
  7 % 3 AS remainder_percent
FROM student
WHERE
  (city IN ('Beijing', 'Tianjin', 'Harbin')
    OR score BETWEEN 60 AND 100
    OR student_name LIKE 'A%'
    OR email IS NOT NULL)
  AND student_id NOT IN (99)
  AND city <> 'Online'
  AND city != 'Online'
  AND score IS NOT NULL
  AND email IS NOT NULL
  AND score >= 60
  AND score <= 100
  AND bonus > 0
  AND tuition < 100000
  AND student_id MOD 2 = 1
ORDER BY score DESC, student_name ASC
LIMIT 10;

-- DISTINCT：对最终结果行去重。
SELECT DISTINCT city
FROM student
WHERE city IS NOT NULL
ORDER BY city ASC
LIMIT 5;

-- ============================================================
-- 5. 聚合、分组和分组后筛选
-- ============================================================

SELECT
  department_id,
  COUNT(*) AS student_count,
  COUNT(email) AS email_count,
  SUM(tuition) AS total_tuition,
  ROUND(AVG(score), 2) AS avg_score,
  MIN(score) AS min_score,
  MAX(score) AS max_score,
  MOD(student_id, 2) AS id_parity_remainder
FROM student
WHERE score IS NOT NULL
GROUP BY department_id, MOD(student_id, 2)
HAVING COUNT(*) > 1
ORDER BY avg_score DESC;

-- ============================================================
-- 6. 表连接、自连接、纵向合并和 FULL OUTER JOIN 的 MySQL 模拟
-- ============================================================

-- INNER JOIN + 普通 JOIN + ON：只保留两表满足连接条件的行。
SELECT s.student_name, e.course_code, e.score
FROM student AS s
INNER JOIN enrollment AS e
  ON s.student_id = e.student_id
JOIN course AS c
  ON e.course_code = c.course_code;

-- LEFT JOIN：保留左表 student 全部行；右表找不到匹配时补 NULL。
SELECT s.student_name, e.course_code
FROM student AS s
LEFT JOIN enrollment AS e
  ON s.student_id = e.student_id;

-- RIGHT JOIN：保留右表 enrollment 全部行；左表找不到匹配时补 NULL。
SELECT s.student_name, e.course_code
FROM student AS s
RIGHT JOIN enrollment AS e
  ON s.student_id = e.student_id;

-- CROSS JOIN：左表每一行和右表每一行组合，不写连接条件。
SELECT s.student_name, c.course_name
FROM student AS s
CROSS JOIN course AS c
LIMIT 10;

-- NATURAL JOIN：数据库按同名列 department_id 自动连接。
SELECT student_name, department_name
FROM student
NATURAL JOIN department;

-- SELF JOIN：同一张 student 表用 e、m 两个别名看成两张副本，查找学生和导师。
SELECT e.student_name AS student_name,
       m.student_name AS mentor_name
FROM student AS e
LEFT JOIN student AS m
  ON e.mentor_id = m.student_id;

-- USING：两表同名为 student_id 时，简化 ON s.student_id = e.student_id。
SELECT s.student_name, e.course_code
FROM student AS s
JOIN enrollment AS e
USING (student_id);

-- UNION：纵向合并两个 SELECT 结果，并去掉重复行。
SELECT student_name AS item_name FROM student
UNION
SELECT course_name FROM course;

-- UNION ALL：纵向合并两个 SELECT 结果，保留重复行。
SELECT student_name AS item_name FROM student
UNION ALL
SELECT course_name FROM course;

-- FULL OUTER JOIN 在 MySQL 中不直接支持；用 LEFT JOIN + UNION + RIGHT JOIN 模拟。
SELECT s.student_name, e.course_code
FROM student AS s
LEFT JOIN enrollment AS e ON s.student_id = e.student_id
UNION
SELECT s.student_name, e.course_code
FROM student AS s
RIGHT JOIN enrollment AS e ON s.student_id = e.student_id;

-- ============================================================
-- 7. 子查询：单行、多行、相关、非相关、WHERE 子查询、SELECT 列子查询、EXISTS、CTE
-- ============================================================

-- 非相关单行子查询：内层先独立算出全体平均分。
SELECT student_name, score
FROM student
WHERE score > (
  SELECT AVG(score)
  FROM student
);

-- 多行子查询：内层返回一组 department_id，外层用 IN 匹配。
SELECT student_name, department_id
FROM student
WHERE department_id IN (
  SELECT department_id
  FROM department
  WHERE budget > 70000
);

-- 相关子查询：内层引用外层 s1.department_id，对外层每行执行一次。
SELECT s1.student_name, s1.score, s1.department_id
FROM student AS s1
WHERE s1.score > (
  SELECT AVG(s2.score)
  FROM student AS s2
  WHERE s2.department_id = s1.department_id
);

-- WHERE 中的非相关子查询：内层先独立得到最小出生年份。
SELECT student_name, birth_year
FROM student
WHERE birth_year = (
  SELECT MIN(birth_year)
  FROM student
);

-- SELECT 列中的子查询：为每个学生带出本专业平均分。
SELECT s1.student_name, s1.score,
       (
         SELECT ROUND(AVG(s2.score), 2)
         FROM student AS s2
         WHERE s2.department_id = s1.department_id
       ) AS department_avg_score
FROM student AS s1;

-- SELECT 1 配合 EXISTS：只判断是否存在满足条件的行，不关心具体取哪一列。
SELECT d.department_name
FROM department AS d
WHERE EXISTS (
  SELECT 1
  FROM student AS s
  WHERE s.department_id = d.department_id
    AND s.score > 80
);

-- ANY：分数比子查询结果集合中的任意一个专业平均分高即可。
SELECT student_name, score
FROM student
WHERE score > ANY (
  SELECT AVG(score)
  FROM student
  GROUP BY department_id
);

-- SOME：SOME 是 ANY 的同义词。
SELECT student_name, score
FROM student
WHERE score > SOME (
  SELECT AVG(score)
  FROM student
  GROUP BY department_id
);

-- ALL：分数必须比子查询结果集合中的每一个专业平均分都高。
SELECT student_name, score
FROM student
WHERE score > ALL (
  SELECT AVG(score)
  FROM student
  GROUP BY department_id
);

-- CTE（WITH 子句）：先把高分学生命名为 high_score，主查询再从这个临时结果集取数。
WITH high_score AS (
  SELECT student_id, student_name, score, department_id
  FROM student
  WHERE score > 80
)
SELECT student_name, score
FROM high_score
ORDER BY score DESC
LIMIT 5;

-- ============================================================
-- 8. 数值函数、字符串函数、日期时间函数、类型转换和 NULL 处理
-- ============================================================

SELECT
  -- 数值函数
  ABS(score - 60) AS distance_from_pass,
  SIGN(score - 60) AS score_sign,
  SQRT(100) AS square_root_100,
  GREATEST(score, 60, 0) AS greatest_score,
  LEAST(score, 100) AS least_score,
  ACOS(0.5) AS acos_half,
  ASIN(0.5) AS asin_half,
  ATAN(1) AS atan_one,
  ATAN2(1, 1) AS atan2_one_one,

  -- 字符串函数
  UPPER(student_name) AS upper_name,
  UCASE(student_name) AS ucase_name,
  LOWER(IFNULL(email, student_name)) AS lower_name_or_email,
  LCASE(IFNULL(email, student_name)) AS lcase_name_or_email,
  LENGTH(student_name) AS byte_length,
  CHAR_LENGTH(student_name) AS char_length,
  LEFT(student_name, 2) AS left_part,
  RIGHT(student_name, 2) AS right_part,
  TRIM(profile) AS trimmed_profile,
  REPLACE(IFNULL(phone, ''), '-', '') AS cleaned_phone,
  SUBSTRING(profile, 1, 4) AS profile_substring,
  CONCAT(student_name, ' / ', city) AS name_city,
  INSTR(profile, 'a') AS instr_position,
  LOCATE('a', profile) AS locate_position,
  REPEAT('Ab', 3) AS repeated_text,
  REVERSE(student_name) AS reversed_name,
  FORMAT(tuition, 2) AS formatted_tuition,
  ASCII(student_name) AS ascii_first_char,
  INSERT(student_name, 1, 2, 'X') AS inserted_name,

  -- 日期时间函数
  ADDDATE(enrollment_date, INTERVAL 7 DAY) AS due_date,
  ADDTIME(class_time, '01:30:00') AS end_time,
  CURDATE() AS current_date,
  CURRENT_DATE AS current_date_alias,
  CURTIME() AS current_time,
  CURRENT_TIME AS current_time_alias,
  CURRENT_TIMESTAMP AS current_timestamp,
  NOW() AS now_value,
  YEAR(enrollment_date) AS year_part,
  MONTH(enrollment_date) AS month_part,
  DAY(enrollment_date) AS day_part,
  DATE(NOW()) AS today_date,

  -- 分支、NULL 处理和类型转换
  CASE
    WHEN score >= 90 THEN 'A'
    WHEN score >= 80 THEN 'B'
    WHEN score >= 60 THEN 'C'
    ELSE 'F'
  END AS grade,
  IF(score >= 60, 'Pass', 'Fail') AS pass_status,
  IFNULL(email, 'No email provided') AS safe_email,
  NULLIF(bonus, 0) AS bonus_or_null,
  ISNULL(email) AS email_is_null,
  CAST(score AS CHAR) AS score_as_text,
  CONVERT(tuition, DECIMAL(10, 2)) AS tuition_number,
  CONVERT('2025-01-31', DATE) AS text_to_date,
  REGEXP_REPLACE(IFNULL(phone, ''), '[^0-9]', '') AS digits_only_phone,

  -- 数据库会话元信息函数
  VERSION() AS mysql_version,
  DATABASE() AS current_database,
  BIN(student_id) AS binary_id,
  CONV(student_id, 10, 2) AS decimal_to_binary,
  CONNECTION_ID() AS connection_id,
  CURRENT_USER AS current_user
FROM student;

-- BINARY：把字符串按二进制方式比较，区分大小写。
SELECT student_name
FROM student
WHERE BINARY student_name = 'Alice Chen';

-- ============================================================
-- 9. 事务、保存点、回滚和权限
-- ============================================================

SET TRANSACTION READ WRITE;

START TRANSACTION;

UPDATE account
SET balance = balance - 100
WHERE account_id = 1;

SAVEPOINT after_debit;

-- 如果中间出现错误，可以撤销 SAVEPOINT 之后尚未提交的改动；这里演示回滚到保存点。
ROLLBACK TO SAVEPOINT after_debit;

COMMIT;

-- GRANT：把 SELECT、INSERT、UPDATE 权限授予指定账号的指定表。
-- 实际运行时需要以管理员账号执行；若账号不存在，应先创建账号。
GRANT SELECT, INSERT, UPDATE
ON school_demo.student
TO 'course_reviewer'@'localhost';

-- ============================================================
-- 10. 清理演示环境
-- ============================================================

DROP TABLE IF EXISTS enrollment;
DROP TABLE IF EXISTS course;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS demo_log;

DROP DATABASE IF EXISTS school_demo;

-- Workbench 提示：执行 DDL 创建库表后，如果 SCHEMAS 面板没有刷新，需要手动刷新 SCHEMAS 面板。
