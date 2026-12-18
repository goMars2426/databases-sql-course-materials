# Databases & SQL 课程资料仓库

> 哈尔滨工业大学（HIT）× 里昂商学院（emlyon business school）｜BSc Data Science｜2026 年 10 月–12 月
> 课程全称：**Databases & SQL**（数据库与 SQL），36 学时，教师：Prof. Rodreck DAVID、Prof. Hareesh PILLAI（Govindarajan 何玄）、Zhong Weibing。
> 本仓库按「**课程 → 章节 → 单个文件 → 原子知识点**」逐级拆解，每个文件都注明：讲什么、包含哪些知识点、考试/实操中的易错点。

---

## 目录

- [0. 课程速览](#0-课程速览)
- [1. 资料分类导航总表](#1-资料分类导航总表)
- [2. 课程大纲与行政文件](#2-课程大纲与行政文件)
- [3. 基础理论：信息系统与数据库入门](#3-基础理论信息系统与数据库入门)
- [4. 数据建模与数据库设计](#4-数据建模与数据库设计)
- [5. SQL 语言基础课件（DDL / DML / DQL）](#5-sql-语言基础课件ddl--dml--dql)
- [6. SQL 进阶课件（子查询 / JOIN / 数据清洗 / 规范化）](#6-sql-进阶课件子查询--join--数据清洗--规范化)
- [7. Tableau Prep 与 Tableau Desktop](#7-tableau-prep-与-tableau-desktop)
- [8. 课堂练习与作业](#8-课堂练习与作业)
- [9. 期中试卷（A / B 两套，含答案）](#9-期中试卷a--b-两套含答案)
- [10. 数据集与练习数据库](#10-数据集与练习数据库)
- [11. 本地复现环境与操作步骤](#11-本地复现环境与操作步骤)
- [12. 知识点速查附录](#12-知识点速查附录)
- [13. 仓库工程说明](#13-仓库工程说明)

---

## 0. 课程速览

| 项目 | 内容 |
| --- | --- |
| 课程目标 | 结构化数据管理、关系数据库设计、数据操纵、复杂 SQL 查询；Tableau Prep Builder 完成 ETL 与数据管道；Tableau Desktop 做分析与可视化 |
| 评估占比 | 实验作业 15%、期中考试 10–15%、最终项目（小组）20–25%、期末考试（闭卷）50%（不同 Session 讲义口径略有差异，以 Syllabus 为准） |
| 软件栈 | MySQL 8.0.25、MySQL Workbench 8.0.26、Tableau Prep Builder、Tableau Desktop |
| 参考教材 | Harrington《Relational Database Design and Implementation》4th ed.；Friedrichsen 等《Concepts of Database Management》10th ed.；Stair & Reynolds《Fundamentals of Information Systems》 |
| 练习平台 | SQLBolt、W3Schools MySQL、Tutorialspoint RDBMS |

**课程主线（按 Session 路线图）**：信息系统与数据库基础 → 数据建模（ERD）→ DDL 建库建表 → DQL 查询与聚合 → DML 增删改 → 子查询与 JOIN → SQL 数据清洗 → 规范化 1NF–3NF → Tableau Prep 数据管道 → Tableau Desktop 分析与仪表盘 → 小组最终项目汇报。

---

## 1. 资料分类导航总表

| # | 文件（位于 `lesson/` 目录） | 类型 | 一句话内容 |
| --- | --- | --- | --- |
| 1 | `Syllabus.pdf` | 大纲 | 课程目标、进度安排、评估方式、教材与软件 |
| 2 | `Syllabus(3).pdf` | 大纲 | 与 `Syllabus.pdf` 内容完全相同的重复副本 |
| 3 | `Teacher Intro.pdf` | 师资 | 授课教师研究方向、教学与论文合作介绍 |
| 4 | `Fundamentals of Information Systems.pdf` | 理论 | 系统/信息系统/IT 概念、IS 六大组件、数据与信息的区别 |
| 5 | `Foundations of Databases.pdf` | 理论 | DFD 数据流图、数据库与关系数据库、主键/外键入门 |
| 6 | `DataModeling.pdf` | 建模 | 关系模型术语、ER 模型三要素、属性类型、基数、画 ERD 三步 |
| 7 | `DDL.pdf` | SQL 课件 | SQL 分支总览、CREATE/ALTER/DROP、数据类型、各类键 |
| 8 | `Data Manipulation Language.pdf` | SQL 课件 | INSERT / UPDATE / DELETE 及驾照申请案例全流程 |
| 9 | `Data Query Language with SQL.pdf` | SQL 课件 | SELECT/WHERE、数值/字符串/日期/高级函数 |
| 10 | `Advanced-Data Manipulation 1.pdf` | SQL 课件 | 子查询类型与运算符、JOIN 与 UNION 入门、外键约束 |
| 11 | `Session 7.pdf` | 课件+练习 | 复习、WHERE vs HAVING、SQL 数据清洗与 s7_practice 库 |
| 12 | `Session 7 with Solutions.pdf` | 课件+答案 | 与 Session 7 同一套讲义，内嵌习题解答 |
| 13 | `Session 8.pdf` | 课件+练习 | JOIN 深入、UNION/UNION ALL、子查询与 CTE |
| 14 | `Session 9 Advanced Databse Modelling.pdf` | 课件 | 数据库设计三阶段、规范化目的与异常、1NF–3NF |
| 15 | `Session 10.pdf` | 课件 | Tableau Prep 数据管道定位、数据清洗流程与检查清单 |
| 16 | `Session 10 - Tableau Prep Practicals.pdf` | 实操指南 | 零售连锁多地区订单数据的 Prep 清洗流水线步骤 |
| 17 | `Session 11  Practice Guide.pdf` | 实操指南 | Tableau Desktop 界面、条形图、MAX/MIN/SUM 辨析、散点图 |
| 18 | `Final Project Assignment Instructions.pdf` | 项目任务 | 小组最终项目：清洗管道 + 分析可视化 + 交付物清单 |
| 19 | `Weekend Homework -MySQL Workbench Setup.pdf` | 安装作业 | MySQL 与 MySQL Workbench 在 Windows 上的安装配置步骤 |
| 20 | `Tableau Prep Installation Instructions.pdf` | 安装说明 | Tableau Prep Builder / Desktop 下载与产品密钥激活 |
| 21 | `1. Class excercise question SELECT with WHERE.docx` | 课堂练习 | FCI 学院库 35 道 SELECT + WHERE 条件查询题（含建表脚本） |
| 22 | `1. Class excercise question DML.docx` | 课堂练习 | FCI 学院库 INSERT / UPDATE / DELETE 各 10 题 |
| 23 | `1. Class excercise nested queries (Q&A).docx` | 课堂练习+答案 | 10 类子查询模式 + 10 个业务问题拆解，附解答 |
| 24 | `Group Activity 2 – Design to SQL Workshop(1).docx` | 小组活动 | 把设计稿落成 CREATE TABLE / INSERT 的 45 分钟工作坊 |
| 25 | `Question_with_Answers-2025mid_term_SET_A(updated).docx` | 期中试卷 A | 40 道单选，四板块，含答案 |
| 26 | `Question_with_Answers-2025mid_term_SET_B(updated).docx` | 期中试卷 B | 与 A 平行的另一套试卷，含答案 |
| 27 | `Practice 2 - Session 8.sql` | SQL 练习 | Session 8 空白习题脚本（JOIN / 分组计数 / 别名） |
| 28 | `Practice 2 - Session 8 Solutions.sql` | SQL 答案 | 上一脚本的参考答案 |
| 29 | `S7_practice_db.sql` | 练习数据库 | 构造的「脏数据」练习库 `s7_practice`（4 张表） |
| 30 | `subquery_practise.sql` | 练习数据库 | 子查询示例库 `subquery_examples`（Employees / Departments） |
| 31 | `HIT SQL Db.sql`（未入库） | 练习数据库 | 课程主库导出脚本（Chinook / movies / athlete_events 三库，约 141 MB，因超 GitHub 大小限制未纳入仓库；库表清单见 10.1） |
| 32 | `Superstore.csv` | 数据集 | Session 11 Tableau Desktop 分析用超级商店订单数据（9994 行） |
| 33 | `Retail Dataset.zip` | 数据集 | Session 10 实操用零售订单数据（中/南/东/西部 + 退货 + 缺失值） |
| 34 | `Online_Store Dataset.zip` | 数据集 | 最终项目用美/法/英三国网店顾客数据 |

---

## 2. 课程大纲与行政文件

### 2.1 `Syllabus.pdf`（与 `Syllabus(3).pdf` 重复）

**讲什么**：课程 Syllabus（教学大纲），规定课程定位、先修要求、学习目标、教学方式、成绩构成、12 次 Session 的日期与主题、配套教材与软件下载地址。

**原子知识点**
- 课程性质：面向无数据库基础学生，从基础概念过渡到高级主题；强聚焦关系数据库的 SQL 查询。
- 学习目标（CLO）：能用 MySQL 设计、查询、管理数据库；编写有效 SQL；用 BI 工具搭建数据管道；获得可迁移的数据管理与分析能力。
- 教学方式：课堂讲授 + 板书示例 + 上机实操（数据库设计与 SQL 查询）。
- 成绩构成：Lab works（个人）15%、Midterm（个人闭卷）10%、Final Project（小组）25%、Final Examination（闭卷）50%。
- 进度安排：Session 1 组织中的数据与数据库基础；Session 2 数据建模与库设计；Session 3 用 SQL 建库；Session 4 SELECT 基础与聚合；Session 5 完整 SELECT、条件与聚合、子查询入门；Session 6 数据合并/转型/子串/JOIN 入门；Session 7–8 复杂 JOIN 与高级子查询；Session 9 SQL 数据清洗与 ETL；Session 10–11 Tableau Prep 管道与函数；Session 12 小组清洗报告与汇报。
- 软件：MySQL、MySQL Workbench、Tableau Prep Builder（官方下载链接见大纲）。
- 教材：Harrington（2016）、Friedrichsen 等（2021）、Stair & Reynolds（2017）。

**⚠️ 易错点**
- 大纲中 Session 编号与后续讲义文件名（Session 7/8/9…）并非一一对应：讲义编号按 David 教授阶段重新编号，复习时以讲义实际内容为准，不要只背 Session 号。
- `Syllabus.pdf` 与 `Syllabus(3).pdf` 是同一文件的两个副本，无需重复学习。

### 2.2 `Teacher Intro.pdf`

**讲什么**：授课教师 Dr. Usharani Hareesh Govindarajan（何玄）的个人介绍：教育背景（上海交大博士后、台湾清华博士等）、工作经历（USST、东京大学、emlyon、SKEMA 等）、研究方向（信息系统、技术预测、证据门控管理）、承担课程、ICRA 类在研论文与期刊编委身份，以及课程 Study Plan。

**原子知识点**
- 研究脉络：使能技术 → 技术变迁 → 技术创新 → 需求与社会影响（VOSViewer 关键词图谱，数据源 Web of Science 1998–2023）。
- 教学覆盖：Spring/Fall 的 AI 与商业 ML、Data & AI、SQL 数据分析、Python 商业分析、数字生态等课程。
- 产业合作案例：OYMotion × Never Mind Coffee 实地实验室（服务场景中的交接条件与情境假设观察）。
- 本课程在教师 HIT 教学清单中对应 Fall *Databases & SQL*。

**⚠️ 易错点**：本文件属于师资与学术背景介绍，**不是考试知识点**；其中研究方法与论文引用仅作背景。

---

## 3. 基础理论：信息系统与数据库入门

### 3.1 `Fundamentals of Information Systems.pdf`（64 页）

**讲什么**：课程第 1 部分——信息系统基础，回答「数据从哪里来」：系统与信息系统（IS）、信息技术（IT）的定义与边界、IS 的六大组件、业务过程如何产生数据、数据与信息的区别、数据的分类。

**原子知识点**
- **系统（System）**：由输入（Input）、处理（Processing）、输出（Output）、反馈（Feedback）、边界（Boundary）与环境（Environment）构成的整体；示例为酒店预订系统（客户端 → 主服务器 → 数据存储 → 报表/预订）。
- **信息系统（IS）定义**：一组相互关联的组件，负责收集、存储、检索、处理数据/信息，以支持组织中的计划、控制、协调、分析与决策。
- **IT 与 IS 的关系**：IT 由硬件、软件、网络组件构成，提供计算能力去处理、转换、传输数据；IS 在此基础上还包含人与流程——IT 是 IS 的工具子集。
- **IS 六大组件**：Hardware（服务器、终端设备）、Networks（互联网、LAN、WAN、VPN、WiFi、蓝牙、NFC 等物理与逻辑连接）、Software（OS、客户端/服务器应用、API、AI）、Data（数据库、大数据）、People（员工、用户、客户、设计者、开发者）、Process（流程、规则、工作惯例）。
- **业务过程（Business Process）**：逐步创造/使用数据、为组织产出价值的活动；消耗资源（硬件、软件、人力、时间、资金）；需在效率与效果间优化；过程本身会产生数据（日期、时间、单号、数量、价格、地址、姓名、操作记录）。
- **数据（Data）**：原始事实（raw facts），只是数字/文字，通常缺少上下文。
- **信息（Information）**：带上下文的、经过处理的、增值的数据——经过汇总、组织、分析。例：`20123` 是数据；`20123` 作为米兰邮编、`20.123 €` 车价、`02/01/23` 实习起始日，才是信息。
- **信息处理循环**：未处理的数据 → 处理（组织化、赋予上下文）→ 可用信息；处理过程比简单排序更复杂。
- **IS 的主要能力**：高速大量数值计算；组织内外快速准确的沟通协作；海量信息小体积存储；全球大量信息的快速廉价获取；快速解释海量数据；半自动业务流程与人工任务自动化。
- **关键结论**：IS 由技术、数据（内/外部、结构化/非结构化）、人、流程的交互产生；根本职责是安全、高效、有效地处理数据与信息，支持业务决策与活动；计算机系统通过技术与自动化提升 IS 的效率与效果。

**⚠️ 易错点**
- 不要把 IS 等同于 IT：**IT 不含人与流程**，IS 才是完整闭环。
- 数据 ≠ 信息：区别在于**上下文与加工**，考题常给一串数字判断是 Data 还是 Information。

### 3.2 `Foundations of Databases.pdf`（60 页）

**讲什么**：两条线——① 用数据流图（DFD）做业务过程分析；② 数据库与关系数据库基础：表、记录、字段、主键、外键，以及「Campus Bites」数据库设计练习。

**原子知识点：DFD 数据流图**
- **DFD 定义**：用于与用户、管理者沟通的图形化工具；做结构化分析以确定逻辑需求；可分析现有系统与拟建系统；聚焦外部实体、过程、数据存储之间的数据流动；简单易学。
- **四种基本符号**（Gane-Sarson 与 Yourdon-Coad 两种记法）：外部实体（External Entity）、过程（Process）、数据存储（Data Store）、数据流（Data Flow）。
  - 外部实体：系统外发送/接收数据的对象（组织、人、外部业务/计算机系统），又称 terminator / source / sink / actor，通常画在图边缘。
  - 过程：改变数据、产生输出的活动（计算、按逻辑排序、按业务规则引导数据流），用短标签描述，如「Submit payment」。
  - 数据存储：供后续使用的文件/仓库（数据库表、登记表单），标签如「Orders」。
  - 数据流：实体、过程、存储之间数据的路径，用带标签箭头表示，如「Billing details」。
- **DFD 类型**：逻辑 DFD 关注系统过程与数据如何流动；物理 DFD 关注数据如何实际落地实现，更贴近实现细节。
- **DFD 规则**：数据不能从实体直接流向数据存储；两个数据存储之间不能直接流动；两个实体之间不能直接流动；每个过程至少有一条输入流和一条输出流；每个数据存储至少有一条输入流和一条输出流；数据流不能交叉；实体只能与过程交换数据；存储只能与过程交换数据；实体的数据必须先经过程才能进存储（反之亦然）；所有过程至少连接一个存储或其他过程。
- **DFD 分层**：0 层（上下文图，整个系统画成单个过程，只显示与外部实体的输入输出）→ 1 层（把上下文图分解为多个子过程，突出主要功能）→ 2 层（再深入一层记录具体运作细节）；高层 DFD 可继续向下细分以暴露更多信息与功能元素。
- **案例**：中国铁路订票系统的 0/1/2 层 DFD（乘客、官网、管理员、订票、车次查询、票务生成、取消过程、数据库）。
- **练习题**：员工奖金 DFD（设计岗 120% 工资、财务岗 110%）；学生成绩与奖品 DFD（>80 笔记本、60–80 平板、<60 耳机）；停车场收费 DFD（6 小时内 6 元、12 小时内 10 元、24 小时内 15 元，禁止超过 24 小时）。

**原子知识点：数据库与关系数据库**
- **数据库定义**：有组织、可存储的数据集合，便于访问、管理与更新；用于管理大量数据（销售记录、预订、注册、客户信息、库存）。
- **数据库类型**：关系数据库、文档数据库、图数据库等，各有 schema、特性与优势；本课程聚焦结构化表格数据与关系数据库。
- **关系数据库**：基于相互关联的表（tables）组织数据的模型；每个库含若干表，表由行（记录 record）与列（字段 field）组成；表内数据有直接逻辑关系；表通过相关数据连接形成关系数据库。
- **主键（Primary Key）**：唯一标识表中每条记录的字段/列；值必须互不相同。
- **外键（Foreign Key）**：用于连接两表、匹配唯一记录的字段；其值存的是另一表主键的值，跨表关联相关记录。
- **复合键（Composite Key）**：当单列不足以保证唯一性时，用多列联合实现唯一性。
- **表属性与设计练习**：以「Campus Bites」校园咖啡馆业务需求为背景，把业务需求翻译为基础关系数据库设计。

**⚠️ 易错点**
- DFD 中**实体与实体、存储与存储、实体与存储之间都不能直接画线**，必须经过过程——这是规则题高频考点。
- 主键唯一标识记录；外键指向另一表的主键；外键本身在子表中不要求是主键。

---

## 4. 数据建模与数据库设计

### 4.1 `DataModeling.pdf`（90 页）

**讲什么**：关系数据库建模基础——RDBMS 存储术语、四类数据模型、ER 模型组成要素（实体/属性/关系）、属性分类、关系基数、画 ERD 的三个步骤，以及 Campus Bites 2.0 案例中「找名词=实体、找动词=关系」的建模方法与映射约束。

**原子知识点：RDBMS 基础术语**
- **元组（Tuple）**：RDBMS 中数据以行的形式表示。
- **表（Table）**：相关数据条目的集合，由行与列构成，是 RDBMS 中最简单的数据存储形式。
- **字段（Field）**：表中更小的实体，包含每条记录的特定信息（如学生表的 ID、name、age、course）。
- **行/记录（Row / Record）**：表中单个条目的具体信息，是水平实体。
- **列（Column）**：表中垂直实体，包含与某一特定字段相关的全部信息（如 name 列含所有学生姓名）。

**原子知识点：数据模型（Data Model）**
- **定义**：对数据描述、数据语义与一致性约束的建模；是 DBMS 中引入抽象的基础实体；定义数据库逻辑结构如何被建模；提供在各抽象层级描述数据库设计的概念工具；定义数据如何相互连接、如何在系统内处理与存储。
- **四类数据模型**：关系数据模型、实体-关系（ER）数据模型、基于对象（Object-based）数据模型、半结构化（Semistructured）数据模型。

**原子知识点：ER 模型（Entity-Relationship）**
- **定位**：高层级数据模型，为指定系统定义数据元素与关系；形成数据库概念设计；用 ER 图呈现数据库结构。
- **实体（Entity）**：对象、类、人或地点；ER 图中用矩形表示；示例铁路系统中的乘客信息、车次信息。
- **弱实体（Weak Entity）**：依赖另一实体存在、自身没有键属性的实体，用双矩形表示。
- **属性（Attribute）**：描述实体性质，用椭圆表示；如 ID、年龄、电话、姓名。四类属性：
  - 键属性（Key Attribute）：唯一标识实体，带下划线；
  - 复合属性（Composite Attribute）：由多个属性组成；
  - 多值属性（Multivalued Attribute）：一个实体可取多个值；
  - 派生属性（Derived Attribute）：由其他属性计算得到。
- **关系（Relationship）**：描述实体之间的联系，用菱形/菱形框表示；四类：一对一（1:1）、一对多（1:M）、多对一（M:1）、多对多（M:M）。
- **画简单 ERD 三步**：① 确定实体（最重要的组成部分）；② 识别关系（通常是动词：buys、contains 等）；③ 添加属性（ID、Name、Phone number 等特征）。
- **案例推演**：铁路订票系统实体=Train information / Ticket information / Passenger information；关系=View train information / Book tickets；属性=Train_ID、List_of_passengers、ID、Name、Phone、Board station、Destination station。
- **Campus Bites 2.0 建模**：从问题陈述中找**名词**得到实体（Product 售卖品、Customer 购买者、Order 交易、Inventory 库存、Employee 员工）；找**动词**得到关系（Customer ___ Order、Employee ___ Sale、Sale ___ Product、Product ___ Inventory）；再落实映射约束（Mapping Constraints）。

**⚠️ 易错点**
- 弱实体没有自己的键属性，依赖强实体——符号是双矩形。
- 建模顺序口诀：**名词 → 实体；动词 → 关系；特征 → 属性；唯一标识 → 键**。
- 概念模型用类图/对象图，逻辑模型用 ER 图（讲义开篇即区分）。

---

## 5. SQL 语言基础课件（DDL / DML / DQL）

### 5.1 `DDL.pdf`（39 页）

**讲什么**：「用 SQL 创建数据库」：SQL 三大分支概览、SQL 查询结构与要素、表的创建/删除/插入、RDBMS schema 浏览；DDL 命令、数据库/表创建语法、MySQL 数据类型分类、DBMS 各类键。

**原子知识点：SQL 分支**
- **SQL 定义**：用于与关系数据库交互的结构化查询语言。
- **三大分支（本课程基础口径）**：DML 表内数据处理；DQL 查询与检索；DDL 定义/修改数据库对象结构。
  - DML：`INSERT`、`UPDATE`、`DELETE`——修改、插入、删除表内数据。
  - DQL：`SELECT`——从数据库检索数据。
  - DDL：`CREATE`、`ALTER`、`DROP`——定义或修改库、表、索引等结构。

**原子知识点：DDL 命令**
- DDL 处理数据库 schema 与数据驻留方式的描述；命令：`CREATE`（建库及表、索引、视图、存储过程、函数、触发器）、`ALTER`（改现有库结构）、`DROP`（删对象）、`TRUNCATE`（清空表全部记录并回收记录占用空间）、`COMMENT`（向数据字典加注释）、`RENAME`（重命名对象）。
- **CREATE DATABASE** 语法：`CREATE DATABASE <name>;`，如 `CREATE DATABASE rdbms;`。
- **CREATE TABLE** 语法：`CREATE TABLE <表名> (<属性列表>);`，示例 license_data 表含 Citizen_id int(10)、name_ varchar(50)、age int(10)、city varchar(50)、eligible varchar(30)，并 `PRIMARY KEY (Citizen_id)`。

**原子知识点：MySQL 数据类型**
- 字段类型与长度应按需定义，避免浪费；三大类：数值型、日期时间型、字符串型。
- **数值型**：`INT`（有符号范围 -2147483648 ~ 2147483647）；`FLOAT`（单精度浮点，精度可达 24 位）；`DOUBLE`（双精度，精度可达 53 位，REAL 是其同义词）；`DECIMAL(M,D)`（解压十进制，需指定显示长度 M 与小数位 D，NUMERIC 为同义词）。
- **字符串型**：`CHAR(M)`（定长 1–255，右侧空格补齐）；`VARCHAR(M)`（变长 1–255，必须指定长度）；`BLOB`/`TEXT`（最大 65535 字符；BLOB 存二进制大对象如图片/文件，排序与比较区分大小写，TEXT 不区分；二者都不指定长度）；`ENUM`（枚举，取值只能是列表中的项或 NULL，如 `ENUM('A','B','C')`）。
- **日期时间型**：`DATE`（YYYY-MM-DD，1000-01-01 ~ 9999-12-31）；`DATETIME`（YYYY-MM-DD HH:MM:SS）；`TIMESTAMP`（1970-01-01 起的时间戳，格式 YYYYMMDDHHMMSS）；`TIME`（HH:MM:SS）；`YEAR(M)`（两位或四位年份；YEAR(2) 为 1970–2069，YEAR(4) 为 1901–2155，默认 4 位）。

**原子知识点：DBMS 键**
- **键的作用**：唯一标识表中任意记录/行；建立并识别表间关系。
- **四类键**：主键（Primary）、候选键（Candidate）、超键（Super Key）、外键（Foreign Key）。
- 示例：teachers 表 `teacher_id integer(5)` 设为主键，插入一条记录并 `SELECT * FROM teachers;` 验证。

**⚠️ 易错点**
- `TRUNCATE` 删的是**全部记录并回收空间**，属于 DDL；`DELETE` 是 DML、可带 WHERE 删指定行——二者分类常考。
- `DECIMAL` 才适合金额；不要用 FLOAT/DOUBLE 存货币（精度误差）。
- `VARCHAR` 必须写长度；`CHAR` 是定长、空格补齐。

### 5.2 `Data Manipulation Language.pdf`（19 页）

**讲什么**：DML 专题——INSERT、UPDATE、DELETE（及 MERGE 等扩展命令），并以「驾照申请系统」案例走完 DFD → ER 图 → RDD → 表列 → 建表/插入/更新/删除 SQL 的完整闭环；含三个 Lab 练习（插入、更新、删除记录）。

**原子知识点**
- **DML 定位**：处理数据操纵，包含最常见 SQL 语句，用于在数据库中存储、修改、检索、删除与更新数据。
- **DML 命令**：`INSERT`（插数据）、`UPDATE`（改现有数据）、`DELETE`（删记录）、`MERGE`（UPSERT：存在则更新、不存在则插入）、`CALL`（调用 PL/SQL 或 Java 子程序）、`EXPLAIN PLAN`（解释数据访问路径）、`LOCK TABLE`（并发控制）。
- **INSERT INTO 语法**：`INSERT INTO table_name (column, column1, ...) VALUES (value, value1, ...);`。
- **UPDATE 语法**：`UPDATE table_name SET column=value, ... WHERE someColumn=someValue;`；示例把 citizen_id=102 的城市改为 'nanjing'。
- **DELETE 语法**：`DELETE FROM tableName WHERE someColumn=someValue;`；注意必须带 WHERE，否则清空全表。
- **案例建模流程（驾照申请）**：① 把信息拆解为聚合数据点（名词=name、ID、phone_number、age；条件=eligible：满 18 / 不满 18 / 正好 18）；② 画 0 层 DFD 并整理实体-关系-属性表（Applicant details ↔ License list，License approval 关系）；③ 画 ER 图或关系数据库设计（RDD）；④ 把 ER/RDD 转为表的列；⑤ 在 MySQL Workbench 写建表、插入、查询 SQL；⑥ 继续 UPDATE 与 DELETE。
- **案例 SQL**：`CREATE DATABASE License_project; USE License_project;` 建 applicant_details 表（citizen_id int(10) 主键、applicant_name varchar(50)、phone_number int(10)、age int(3)），插入两行，更新 101 号年龄为 30，删除 109 号。

**⚠️ 易错点**
- UPDATE / DELETE **不加 WHERE 会作用于全表**，考试与实操都要先备份或确认条件。
- 电话、身份证等编号用字符串更稳妥（前导零、加号、长度问题），讲义示例用 int 仅为演示。
- DML 只动数据，不动表结构；改结构属于 DDL。

### 5.3 `Data Query Language with SQL.pdf`（33 页）

**讲什么**：DQL 专题——SELECT 基础（全列/指定列/WHERE 过滤）、比较与范围/模式匹配运算符、MySQL 内置函数四大类（数值、字符串、日期、高级）及 IF 条件示例。

**原子知识点：SELECT 基础**
- **SELECT ***：`SELECT * FROM table_name;` 取整表所有列。
- **指定列**：`SELECT column_name(s) FROM table_name;`，只取需要的字段。
- **WHERE 子句**：过滤记录，只提取满足条件的行；`SELECT col1, col2, ... FROM table_name WHERE condition;`。
- **WHERE 运算符**：`=` 等于；`>` `<`；`>=` `<=`；`<>` 不等于（某些 SQL 版本写作 `!=`）；`BETWEEN` 某范围；`LIKE` 模式匹配；`IN` 匹配列的多个可能值之一。

**原子知识点：MySQL 函数**
- **函数概念**：一段执行操作并返回结果的代码；有的接受参数、有的不接受；MySQL 内置函数在服务器端已实现，可在检索/保存前对数据加工。
- **函数四大类**：字符串函数、数值函数、日期函数、高级函数（决策、二进制、类型转换、NULL 处理等）。
- **数值函数与算术运算符**：算术运算 `+ - * /`、整数除法 `DIV`、取模 `%` 或 `MOD`；函数 `ABS`、`ACOS`、`ASIN`、`ATAN`、`ATAN2`、`AVG`、`COUNT`、`GREATEST`、`LEAST`、`MAX`、`MIN`、`MOD`、`SIGN`、`SQRT`、`SUM`。
- **数值函数示例**：员工奖金 = 工资 ×1.2，`SELECT salary*1.2 AS newbonus FROM employee;`。
- **字符串函数**：`ASCII`、`CHAR_LENGTH`、`FORMAT`、`INSERT`（字符串中插入子串）、`INSTR`、`LCASE/LOWER`、`LEFT`、`LENGTH`（字节长度）、`LOCATE`、`REPEAT`、`REPLACE`、`REVERSE`、`RIGHT`、`TRIM`（去首尾空格）、`UCASE/UPPER`；示例 `SELECT UCASE(emp_name) FROM employee;`。
- **日期函数**：`ADDDATE`（加时间/日间隔返回日期）、`ADDTIME`、`CURDATE`、`CURRENT_DATE`、`CURRENT_TIME`、`CURRENT_TIMESTAMP`、`CURTIME`；示例 `SELECT CURRENT_TIMESTAMP();`。
- **高级函数**：`BIN`、`BINARY`、`CASE`（遍历条件、返回首个满足条件的值）、`CAST`（转指定数据类型）、`CONNECTION_ID`、`CONV`（进制转换）、`CONVERT`（转类型或字符集）、`CURRENT_USER`、`DATABASE`（返回当前库名）、`IF(condition, v_true, v_false)`、`IFNULL`（表达式为 NULL 时返回指定值）、`ISNULL`、`NULLIF`（两表达式相等返回 NULL，否则返回第一个）。
- **IF 示例**：`SELECT citizen_id, applicant_name, IF(age>18,"Yes","No") FROM applicant_details;`。

**⚠️ 易错点**
- `COUNT(column)` 忽略该列 NULL 值；`COUNT(*)` 统计行数——与 Session 7 聚合函数考点一致。
- `LENGTH` 是字节数、`CHAR_LENGTH` 是字符数；多字节字符（中文）二者不同。
- 聚合函数作用于数值列；对字符串列用 SUM/AVG 无意义。

---

## 6. SQL 进阶课件（子查询 / JOIN / 数据清洗 / 规范化）

### 6.1 `Advanced-Data Manipulation 1.pdf`（31 页）

**讲什么**：进阶数据操纵第 1 讲——SELECT 复习、子查询（类型、运算符、相关/非相关、WHERE/SELECT 子句中的子查询、EXISTS）、最佳实践；数据合并：JOIN 与 UNION/UNION ALL；MySQL 三类 JOIN；外键约束与父子表；Inner / Left / Right Join 语法与示例。

**原子知识点：子查询（Subquery）**
- **定义**：嵌套在另一个 SQL 查询中的查询（inner query / nested query）；把复杂操作拆成更小、更易管理的部分。
- **单行子查询**：只返回一行结果，如 `SELECT * FROM Students WHERE age = (SELECT MAX(age) FROM Students);`。
- **多行子查询**：返回多行结果，如 `SELECT * FROM Courses WHERE course_id IN (SELECT course_id FROM Course_Assignments WHERE final_grade > 90);`。
- **子查询运算符**：`IN`（值是否匹配列表中任一项）；`EXISTS`（测试是否存在返回行）；`ANY/SOME`（与列表中任一值比较）；`ALL`（与列表中所有值比较）。
- **示例库**：Employees（employee_id 主键、name、department_id、salary DECIMAL(10,2)）与 Departments（department_id 主键、department_name、budget DECIMAL(12,2)）。
- **WHERE 中的单值子查询**：查工资高于全体平均的员工：`WHERE salary > (SELECT AVG(salary) FROM Employees)`。
- **IN 多行子查询**：查预算超 7 万的部门中的员工。
- **相关子查询（Correlated）**：内层引用外层查询的列，对外层每一行执行一次；示例查工资高于本部门平均的员工（e1 与 e2 自连接比较）。
- **SELECT 子句中的子查询**：在结果列中直接带出部门平均工资作为对照。
- **EXISTS 子查询**：查至少有一名员工工资超 8 万的部门；`SELECT 1` 仅判断存在性。
- **最佳实践**：尽量用 JOIN（通常更高效）；用 WHERE 限制子查询结果；先单独测试子查询再嵌套；注意相关子查询在大数据集上可能较慢。
- **子查询要点对照**：单值子查询配合 `= > < >= <=`；多值配合 `IN / NOT IN`；相关子查询引用外层、逐行运行；非相关子查询独立于外层、只运行一次；`EXISTS / NOT EXISTS` 只检查是否有返回行。

**原子知识点：数据合并与 JOIN**
- **合并数据定义**：从关系数据库的多表/多源检索并合并数据。
- **两类关键操作**：Joins（按相关列连接两表或多表的行）；`UNION` 与 `UNION ALL`（合并多条 SELECT 的结果；UNION 去重，UNION ALL 保留重复）。
- **MySQL JOIN 三类**：`INNER JOIN`（简单连接，最常用）、`LEFT OUTER JOIN`（左连接）、`RIGHT OUTER JOIN`（右连接）。
- **外键约束**：防止破坏表间链接的动作；外键是一表中引用另一表主键的字段（或字段组合）；含外键的表称子表（child），被引用主键的表称父表/被引用表（parent / referenced）。
- **外键语法**：`FOREIGN KEY (phone) REFERENCES traffic_voilation (phone);`；示例 skema6 中 traffic_voilation 以 phone 为主键，license_data 以 phone 为外键。
- **INNER JOIN**：返回满足连接条件的所有行；语法 `SELECT columns FROM table1 INNER JOIN table2 ON table1.column = table2.column;`。
- **LEFT JOIN**：返回左表全部行，右表只取满足条件的行；不匹配处右表列为 NULL。
- **RIGHT JOIN**：返回右表全部行，左表只取满足条件的行。

**⚠️ 易错点**
- 单值子查询必须用 `= > <` 等比较符；多值子查询误用 `=` 会报错，必须用 `IN / ANY / ALL / EXISTS`。
- 相关子查询性能差：大数据集优先 JOIN。
- UNION 上下两 SELECT 的列数与类型必须对应；UNION 去重有额外开销，确定无重复时用 UNION ALL。

### 6.2 `Session 7.pdf`（80 页，答案版见 6.3）

**讲什么**：Rodreck David 阶段第 1 讲——课程路线图与评估复习；BI 标准流程与 ETL/ELT；多来源运营数据处理；SQL 全分支（含 TCL、DCL）；数据清洗前先理解数据；运算符与聚合函数复习；WHERE 与 HAVING 的区别与worked example；`s7_practice` 练习库使用说明；HIT 主库介绍。

**原子知识点**
- **课程路线图**：SQL 数据整理与清洗 → JOIN 与子查询深入 → 高级数据库建模 1NF–3NF → Tableau 数据管道与流程 → Tableau 分析与业务问题 → 最终项目汇报。
- **评估口径（David 版）**：Lab work（课堂个人）15%、Mid-term（闭卷个人）15%、Final Project（小组课堂汇报）20%、Final Examination（闭卷个人）50%。
- **标准 BI 流程**：多来源数据（财务、CRM、运营等）→ ETL/ELT（Extract, Transform & Load）→ 数据仓库 / OLAP 引擎 → 报表引擎 / 仪表盘 / 即席报表 → 用户与决策；结构化数据用 BI 工具（MySQL、PostgreSQL、Tableau、PowerBI、Alteryx 等）做标准分析。
- **多来源数据处理**：组织中常需上传并处理来自部门、子单元、外部来源的现有数据；此时不需要像前几节课那样建库，但必须用 DQL 完成数据清洗——这是本阶段核心。
- **SQL 全分支**：
  - DDL：CREATE、DROP、TRUNCATE、ALTER（定义/修改库结构）；
  - DML：INSERT、UPDATE、DELETE、CALL、LOCK、EXPLAIN（增改删数据）；
  - TCL（事务控制语言）：COMMIT、ROLLBACK、SAVEPOINT、SET、Transaction（把一组任务归入单一执行单元）；
  - DQL：SELECT（读取与查询）；
  - DCL（数据控制语言）：GRANT 等（授予、撤销、控制数据访问）。
- **数据清洗第一步**：理解数据——结构、维度、属性、变量、取值、上下文与含义；先于一切清洗动作。
- **数据类型复习**：字符串型、数值型、日期时间型（附 W3Schools 参考链接）。
- **WHERE 扩展运算符**：`=`（排序规则 _ci 下大小写不敏感的精确相等）；`!= / <>`；`LIKE / NOT LIKE`（模式匹配，大小写不敏感）；`%`（配合 LIKE 匹配零个或多个字符，如 `LIKE '%AT%'` 匹配 AT、CAT、BATS、ATTIC）；`_`（匹配单个字符，`LIKE 'AN_'` 匹配 AND 不匹配 AN）；`IN (...)` / `NOT IN (...)`。
- **聚合函数**：`COUNT(*)` 统计表行数（不指定列）；`COUNT(Column)` 统计该列非 NULL 行数；`MIN`、`MAX`（列内最小/最大数值）；`AVG`（数值列平均）；`SUM`（数值列求和）。
- **运算符 vs 函数**：二者都取一个或多个值产生结果；区别主要在语法；运算符有优先级（如 `2 + 3 * 4 = 14` 而非 20）。
- **聚合函数使用要点**：必须指定作用字段；字段应含数值；可用别名（Alias）给新变量命名；参考 SQLBolt。
- **WHERE 与 HAVING**：`WHERE` 在分组前过滤**单行**；`HAVING` 在 `GROUP BY` 分组后过滤**组**，基于 SUM/COUNT/AVG 等聚合函数；分组后不能再用 WHERE 过滤聚合结果。
- **Worked example**：订单表按客户汇总已完成订单的总消费、只保留消费 >500 的客户：`WHERE status='completed'`（分组前行过滤）→ `GROUP BY customer_id` → `HAVING SUM(amount) > 500`（分组后组过滤）→ `ORDER BY total_spent DESC`。
- **错误提示**：把 `SUM(amount) > 500` 写进 WHERE 会触发 MySQL Error 1111「Invalid use of group function」。
- **配套练习库**：打开并执行 `S7_practice_db.sql`，生成 `s7_practice` schema 与 4 张故意做脏的小表；行数应为 customers_raw 12、orders 14、employees 8、products_raw 8。
- **HIT 主库**：`HIT SQL Db.sql` 是较大的多数据库导出脚本，本机导入耗时取决于性能；其 DDL/DML 已完成，课堂上用 DQL 处理数据集。

**⚠️ 易错点**
- 聚合条件进 HAVING、行条件进 WHERE；写反会报 1111 错误。
- `%` 匹配零到多字符、`_` 匹配单字符；二者只与 LIKE/NOT LIKE 配合。
- 清洗前必须先探查数据；不要一上来就改数据。

### 6.3 `Session 7 with Solutions.pdf`（89 页）

**讲什么**：与 `Session 7.pdf` 同一套讲义，页面内嵌习题的参考解答（数据清洗、分组聚合、WHERE/HAVING 练习题的答案版）。使用建议：先独立完成 6.2 中的练习，再对照本文件批改。

**原子知识点**：与 6.2 完全相同；差异仅为每个课堂练习之后附 SQL 解答与结果对照，便于自查聚合、分组、过滤顺序是否正确。

**⚠️ 易错点**：答案版可能与空白版在个别阈值上不同（如讲义正文写「>100 tracks」、答案写「>213 tracks」；空白习题写「even PlaylistId」、答案做「odd」）——以题目实际要求为准，不要照抄答案数字。

### 6.4 `Session 8.pdf`（57 页）

**讲什么**：JOIN 与高级子查询深入——JOIN 种类全景、主键/外键回顾、Chinook schema 实例、INNER JOIN 与 UNION、LEFT/RIGHT JOIN 可视化、UNION ALL 与 INNER JOIN 的区别、UNION 与 INNER JOIN 的本质差异；并引入 CTE（公共表表达式）。

**原子知识点**
- **JOIN 作用**：把相关表的数据合并成单一结果集，再做后续操作；除最常用的 INNER JOIN 外，还有多种 JOIN 控制两表如何合并。
- **MySQL 可用 JOIN 种类**：Inner Joins；Outer Joins（Left/Right）及其变体；Full Joins / Full Outer Joins（在 MySQL 中需模拟实现）；Cross Joins（无参照完整性）；Self Joins（自连接）；Natural Joins（不保证参照完整性）。
- **PK / FK 回顾**：主键是表中唯一标识记录的列；外键在存在可链接唯一记录时建立相关数据链接；思考题：外键需要是其源表的主键吗？外键必须引用被链接表的主键吗？复合主键何时需要？
- **Chinook 示例库**：以 Chinook 数据库 schema 展示表之间的链接关系；业务问题示例：取客户姓氏（别名 customer）与支持客服员工姓氏（别名 Rep），关联 Customer 与 Employee 表中「该员工是该客户支持代表」的记录。
- **INNER JOIN 实操**：连接 PlaylistTrack 与 Track 表；易错点：忘记指定列所属表、拼写错误会导致报错。
- **UNION 基础**：MySQL UNION 教程对比 UNION 与 UNION ALL；UNION 去除重复行。
- **UNION ALL vs INNER JOIN**：UNION ALL 纵向叠加多行结果；INNER JOIN 按参照完整性（键）横向匹配行。
- **UNION vs INNER JOIN**：UNION 去重；JOIN 按键匹配记录。
- **LEFT JOIN 语义**：取 A 表全部记录 + B 表满足条件的记录；不匹配时 B 表列出现 NULL。
- **CTE**：本讲引入 Advanced SQL with CTEs（WITH 子句封装临时结果集，供后续查询引用）。

**⚠️ 易错点**
- MySQL 不直接支持 FULL OUTER JOIN，需用 LEFT JOIN + UNION + RIGHT JOIN 模拟。
- Natural Join 按同名列自然连接，列名不一致或多列同名时结果不可控，不保证参照完整性。
- JOIN 前先在 schema 图上认清主外键关系；多表同名列必须用表名/别名限定，否则报歧义列错误。

### 6.5 `Session 9 Advanced Databse Modelling.pdf`（48 页）

**讲什么**：复习 JOIN 与 CTE 后进入关系数据库建模与规范化——数据库设计三阶段、ERD 与逻辑 schema、规范化的目的与冗余/异常问题、主键与非键属性、规范化范式流程 UNF→1NF→2NF→3NF（课堂聚焦到 3NF）。

**原子知识点：数据库设计**
- **设计三阶段**：概念设计（Conceptual，ERD）、逻辑设计（Logical，schema）、物理设计（Physical，分片 sharding、索引 indexing）。
- **ERD（概念设计）**：展示实体及其关系；概念实体是业务环境中必须采集数据的对象（人、物理事物、事件）。
- **Schema / 逻辑图（Tabular view）**：实体表现为表；行是实体实例；列是实体属性；并标注数据类型与键。
- **基数（Cardinality）**：实体间关系的数量约束（1:1 / 1:M / M:1 / M:M）。

**原子知识点：规范化（Normalization）**
- **定义**：把表分解（decompose）以消除数据冗余与插入/更新/删除异常的系统化方法；多步过程：数据表格化、去除重复、建立表间关系。
- **目标表述**：「创建这样的关系——每个依赖都依赖于键、整个键、且仅依赖于键」。
- **为什么需要规范化**：消除冗余数据以维护数据完整性；通过一处存储、他处引用来保持数据一致性与依赖逻辑性；优化 RDBMS 存储与计算效率；使数据库结构更可扩展、更易适配；重复数据会增加不一致风险。
- **不规范化的代价**：冗余占用额外内存、数据难以处理和更新且易丢失；插入/更新/删除异常频繁出现。
- **三类异常（学生表示例：Roll No.、Name、Branch、H.O.D.、Office_Tel）**：
  - **插入异常**：新生未选专业前无法插入学生记录，或专业信息只能填 NULL；同专业 100 名学生要重复 100 遍专业信息。
  - **更新异常**：HOD 离职或换人后，所有学生记录都要更新；漏掉任一记录即导致数据不一致。
  - **删除异常**：学生信息与专业信息混在一张表；若某专业只剩一名学生且其退学/被删，专业信息也随之丢失。
- **原则**：不应把两个不同实体（如 Student 与 Branch）长期放在同一张表。
- **主键与非键属性**：student_id 列唯一标识每行，为主键；其余列为非键属性。
- **范式层级**：UNF → 1NF → 2NF → 3NF → BCNF → 4NF → 5NF；本课程聚焦前三种最重要：1NF 去除重复组（多值）、2NF 去除部分依赖、3NF 去除传递依赖。
- **1NF 四条规则**：只有原子（不可再分）的属性/列；列值来自同一域；所有列名唯一；数据存储顺序无关。反例：emp_skills 列存逗号分隔的多个技能值，违反原子性，不满足 1NF。

**⚠️ 易错点**
- 2NF 针对**部分函数依赖**（非键属性依赖于复合主键的一部分）；3NF 针对**传递依赖**（非键属性依赖于另一非键属性）。
- 规范化不是越高越好：过度规范化会增加 JOIN 数量与查询复杂度，工程上常按 3NF/BCNF 权衡。
- 异常三兄弟要能结合实例判断：插入缺信息、更新要改多行、删除丢无关信息。

### 6.6 `Session 10.pdf`（51 页）

**讲什么**：Tableau Prep Builder 数据准备管道定位；数据准备、清洗与丰富化的概念；数据清洗报告的审计价值；清洗流程五步；清洗检查清单（维度/单位、缺失数据、结构错误、重复冗余、离群值）。

**原子知识点**
- **BI 流程中的位置**：SQL 负责数据抽取与清洗；多来源数据经 BI 工具（Tableau、PowerBI、Alteryx、Excel 等）进入数据仓库与分析层。
- **Prep 可做的事**：连接并抽取数据；清洗数据；分组与替换（Group and Replace）；处理常见字符；数据透视（Pivoting）；日期/时间处理；JOIN、UNION、`STR()`、`TRIM()`、`SPLIT()`、`DATEDIFF()`、`REPLACE()` 等函数与逻辑表达式。
- **数据准备/清洗/丰富化定义**：识别并纠正/修复/移除数据中的错误以提升分析前质量；包括添加或合并字段以丰富数据、为分析做准备。
- **为什么现实数据是脏的**：组织各来源采集与记录数据的方式不标准化；重复、误标、损坏及其他错误大量存在。
- **数据清洗报告**：保留审计轨迹、跟踪工作、确认流程正确；解释清洗步骤以保证数据质量、可靠性与有效性；记录步骤还能反馈给数据源以改进采集。
- **清洗流程五步**：① 备份原始/主数据；② 数据探查：理解上下文与内容（结构、维度等）；③–④ 发现并处理数据中的不规则/错误；⑤ 报告发现并上传供分析。
- **备份原则**：保存原始文件、用副本工作；多数 RDBMS 允许只 SELECT（读）待清洗数据，在准备好提交前不改原始数据集。
- **探查要点**：清洗前理解 Content（是什么）与 Context（为什么）；搞清结构、维度、变量、取值、上下文与含义。
- **检查清单五类问题**：
  - **维度与单位**：不同工具采集的数据维度/单位可能不同；比较合并前需统一到同一标准/格式；若无法统一则分开独立分析。例：TikTok 粉丝数与 Instagram 粉丝数的 K/单位换算。
  - **缺失数据（Missing data）**：识别 NULL、空串、占位符并决定处理策略。
  - **结构错误（Structural errors）**：格式错误或字段错位（数据进了错误的列）。
  - **重复与冗余（Duplicates & Redundancy）**：多来源合并可能产生重复；有时只差一个字符（含空格）；处理方式为只保留一份、其余删除，或在重复不完全相同时合并/判定哪份正确。
  - **离群值（Outliers）**：识别并按业务含义决定保留、修正或剔除。

**⚠️ 易错点**
- 清洗第一步永远是**备份原始数据**，第二步是探查，不要跳过直接改。
- 单位/维度不统一是合并前的硬性前提；只看字段名相同不够，还要看取值口径。

---

## 7. Tableau Prep 与 Tableau Desktop

### 7.1 `Session 10 - Tableau Prep Practicals.pdf`（32 页）

**讲什么**：大型零售连锁数据清洗项目实操指南——四个地区、多年订单数据在 Tableau Prep Builder 中连接、审计、清洗、合并成可分析数据集的分步流程；对应 `Retail Dataset.zip` 数据。

**原子知识点：流程与界面**
- **案例背景**：跨国零售连锁总部要分析过去四年产品销售与利润；各地区录入方式不标准（南部甚至按年份分文件），必须先做数据清洗。
- **连接数据（Input step）**：打开 Prep 后 Connections 窗格添加连接；Input 步骤是数据摄入点与流程起点；可以有多个 Input 步骤，部分可含多个数据文件。
- **工作区两大区域**：Flow pane（顶部流程面板，可视化构建工作流）；Input pane（底部输入面板，配置摄入方式，显示字段、数据类型与样例值）。
- **多文件合并（Wildcard Union）**：把同目录下结构相似、命名相近的多个文件合并进一个 Input 步骤；文件须在同一父目录或子目录；南部 2015–2018 四个 CSV 用 Union multiple tables + Apply 纳入。
- **混合文件类型**：Central 为 CSV、East 为 XLSX、West 为 CSV，可拖拽到 Flow 面板加入流程；连接时选对文件类型。
- **数据探查与审计**：选中 Input 步骤可看到摄入设置、包含字段与值预览；据此决定纳入/排除字段、修正错误数据类型；大数据集 Prep 自动抽样，可在 Data Sample 标签调整样本。
- **预发现问题（按地区）**：West 的 State 用缩写、其他文件用全称；大量 `Right_` 前缀字段是重复列，可在 Input 步骤直接移除；Central 订单日期/发货日期被拆成月、日、年三个字段，部分字段数据类型与其他文件不同，且缺少 Region 字段；East 的 Sales 值带货币代码。
- **数据审计日志（课堂练习，20 分钟）**：每个 Input 后加临时 Clean 步骤，用 Profile 窗格记录所有问题；要求跨所有文件（含退货文件）至少记录 15 个问题：字段名、数据类型、缺失字段、日期格式、取值单位、NULL、空行、重复行；日志在后续 Parts 3–5 修复时逐条勾销。
- **清洗步骤（Clean step）**：按需添加清洗步骤做过滤、合并、拆分、重命名等；添加聚合步骤（Aggregation）可分组聚合、更改数据粒度；步骤间自动连接流程线，缺线流程会断裂报错。
- **工作区三部分**：Flow pane、Profile pane（带工具栏，按分箱汇总字段值，快速看出相关值、离群值与 NULL）、Data grid（字段行级明细）。
- **计算字段（Calculated Field）**：给 Central 补缺失的 Region 字段——Create Calculated Field，命名 Region，输入常量 `"Central"` 保存。
- **变更追踪**：字段值改动记录在 Changes 面板，并在流程步骤与 Profile 字段上加注释图标，便于回溯每步操作。
- **日期合并（续）**：把 Central 拆分的订单月/日/年、发货月/日/年分别合并为两个完整日期字段（讲义后续页面展开）。

**⚠️ 易错点**
- 合并前先逐文件审计并记录问题；不要边连边洗、漏掉重复列或类型错误。
- `Right_` 重复字段、State 缩写、货币符号、拆分日期、缺 Region 是本案例五类典型坑，最终项目可对照复用。

### 7.2 `Session 11  Practice Guide.pdf`（82 页）

**讲什么**：Tableau Desktop 基础数据分析与可视化实操——界面与数据窗口、维度/度量、条形图构建、过滤钻取、MAX/MIN/SUM 的语义辨析、散点图；对应 `Superstore.csv` 数据。

**原子知识点**
- **实操准备**：启动 Tableau，下载 Superstore.csv，用其探索课程讨论过的各类分析，最后创建可视化与交互式仪表盘。
- **Tableau Desktop 界面**：底部新建工作表标签；可创建工作表、仪表盘（Dashboard）、故事（Story）；可重命名、拖拽排序、复制工作表、复制格式。
- **菜单与工具栏**：顶部菜单含强大控制；工具栏含 Undo（可无限撤销，鼓励探索）；Tableau Desktop 无自动保存，需定期手动保存。
- **数据窗口（Data Window）**：左侧列出打开的数据连接；选定连接后列出其字段，分为维度（Dimensions）与度量（Measures）；还显示集合（Sets）与参数（Parameters）。
- **Shelves and Cards**：维度与度量拖到对应架/卡片上构成视图。
- **条形图练习**：按 Sub-category 分析 Sum of Sales；再按 Category、Sub-category 与 Profit Ratio 展开；读图结论：Tables 销量大但不盈利；Paper 最盈利；Binders 销量与 Paper 接近但利润 -303.2（亏损）；Chairs 销售额第二、仅勉强保本。
- **过滤与钻取**：把 Category 拖到 Filter 卡片过滤掉 Office Supplies，再按层级钻取查看其余类别。
- **描述性汇总练习题**：每个客户的最高销售额是多少？哪位客户总销售额最高？
- **MAX() 语义辨析**：MAX 求数据集/数组中的最高值；用于客户维度时给出该客户**单笔最高**销售额，**不是总销售额**；MIN 反之。
- **SUM() 语义辨析**：SUM 把集合内所有值相加；按客户汇总才得到该客户**总销售额**。
- **散点图（Scatter plot）**：后续页面讲解两度量关系的散点图构建与解读。

**⚠️ 易错点**
- 「最高销售额」与「总销售额」是两道题：前者用 MAX、后者用 SUM；混淆是可视化分析高频错误。
- 维度（定性/分组字段）与度量（定量/可聚合字段）拖错架会导致视图无法生成。
- Desktop 不自动保存，实操中勤存盘。

### 7.3 `Final Project Assignment Instructions.pdf`（4 页）

**讲什么**：小组最终项目任务书——分两部分：① 用 Tableau Prep Builder 清洗并合并法/英/美三国网店顾客数据，建成干净数据集；② 用 Tableau Desktop 回答业务问题、做描述性与基础预测分析、构建可视化与交互式仪表盘；规定交付物与汇报要求；对应 `Online_Store Dataset.zip`。

**原子知识点：第一部分——清洗与管道**
- **目标**：把多国多文件顾客数据 consolidates 为一份干净电子表格，保证数据质量、准确性与一致性，为分析阶段就绪。
- **数据探查**：熟悉各文件结构、维度、格式；列出发现的所有不规则与错误（变量、取值、单位、数据类型）；把每个问题与可用 Prep 解决方案对应。
- **可用手段**：SQL JOIN、UNION；字符串 Concatenation、Substring、Trim、Replace、Split；逻辑表达式 IF / THEN / ELSE IF / ELSE / END；决定如何处理 NULL、空串、离群值等问题。
- **格式注意**：并非所有清洗问题都靠函数与逻辑表达式解决；字段加载不当时需检查/调整数据源文件格式；优先开放标准格式而非专有格式，便于在 Prep 及其他 BI 软件中解析。
- **数据丰富化（Enrichment）**：除清洗外，工作还须按课程概念与实践做数据丰富化。
- **清洗报告**：撰写并提交综合报告，解释并论证清洗过程中的每步操作；用 Prep 截图说明关键步骤；说明转换决策的理由；报告受众是数据源方——应告诉他们什么、为什么。

**原子知识点：第二部分——分析与可视化**
- **业务问题**：基于探查与清洗，提出至少 3 个数据可真实回答的、有业务意义的分析问题，体现对数据集结构、变量与业务价值的理解。
- **描述性 + 预测性分析**：描述性分析总结关键模式、趋势与特征；至少应用一种课堂介绍的基础预测技术（如回归或 Tableau 时间序列预测）生成前瞻洞见。
- **洞见可视化**：至少创建 5 个高质量、彼此不同的可视化，每个回答一个或多个业务问题；标题清晰、标签规范、图表类型与数据和洞见匹配。
- **交互式仪表盘**：一个或多个整合可视化的仪表盘；含交互式过滤器（日期范围、类别、地区等），动态更新相关图表；具备交叉过滤（cross-filtering）：在一个视图中选择数据可过滤其他视图。
- **叙事**：简短文字解释每个关键发现；整体分析、洞见与仪表盘须专业、可执行、与业务问题清晰关联。

**交付物清单**
1. Tableau Prep Flow（扩展名 **`.tflx`** 而非 `.tfl`；tflx 嵌入数据，tfl 不嵌入）；流程须文档化、有条理、必要处加注释说明清洗过程。
2. 清洗后数据集副本：`.hyper` 或 `.csv`。
3. 数据清洗报告：**PDF**（可先写 Word 再导出 PDF，避免图片/截图/版式错位）。
4. Tableau Workbook（Desktop）：扩展名 **`.twbx`** 而非 `.twb`（twbx 嵌入数据）；含分析与仪表盘，并附关键发现叙事。

**汇报要求**：准备 `.pptx`；汇报中可在 PPT 与 Tableau 间切换；全体组员都应能汇报；提交汇报顺序；每次汇报 **12 分钟**（监考在剩 6 分钟、3 分钟及停止时提醒）；汇报后会被提问。

**数据集说明**
- France：`France_online_store_1.xlsx`、`France_online_store_2.csv`；
- UK：`UK_online_store_customer_data.xlsx`（含 UK_online_store_1、UK_online_store_2 两个 sheet）；
- US：`US_online_store_1.xlsx`、`US_online_store_2.xlsx`、`US_online_store_3.csv`。
- 时间数据均为 UTC 标准，无需时区转换；除此之外的元素都需清洗与重构。小组参与成员姓名须写入清洗报告。

**⚠️ 易错点**
- 交付扩展名极易写错：流程 `.tflx`、工作簿 `.twbx`、报告 PDF；缺 `x` 意味着数据未嵌入，他人打开会丢数据。
- 预测分析不是必选复杂模型：回归或时间序列预测即可，但必须在报告/工作簿中说明。
- 清洗报告面向数据源方：重点是「发现了什么问题、怎么修的、为什么这样修」。

### 7.4 `Weekend Homework -MySQL Workbench Setup.pdf`（51 页）

**讲什么**：MySQL 与 MySQL Workbench 在 Windows 上的安装配置周末作业：前置依赖、下载安装包、Setup Type、服务器配置（独立服务器/复制、配置类型、连接方式、 root 密码、Windows 服务名 MySQL80、InnoDB 等）。

**原子知识点**
- **技术栈版本**：MySQL 8.0.25、MySQL Workbench 8.0.26。
- **前置要求**：MySQL 安装软件、Microsoft .NET Framework 4.5.2、Microsoft Visual C++ Redistributable for Visual Studio 2019、内存 4 GB（建议 6 GB）。
- **下载**：MySQL 官网 Windows Installer（8.0）MSI 安装包。
- **安装步骤要点**：解压后双击 MSI；Setup Type 选 Full；缺少依赖可 Execute 自动安装或跳过；安装完成后配置 MySQL Server（Router 通常无需配置）；Server 选择 Standalone MySQL Server / Classic MySQL Replication（也可按需求选 InnoDB Cluster）；配置类型与连接选项；设置 root 密码；Windows 服务名 MySQL80。

**⚠️ 易错点**：安装失败最常见原因是缺 VC++ Redistributable 或 .NET Framework；先装依赖再跑 MySQL Installer。

### 7.5 `Tableau Prep Installation Instructions.pdf`（1 页）

**讲什么**：Session 10 前必须完成的 Tableau 安装与激活：同时下载 Tableau Prep Builder 与 Tableau Desktop；用课程产品密钥激活；已装试用版时通过 Help → Manage Product Keys 更新许可证。

**原子知识点**
- 下载地址：Tableau 培训激活页（tableau.com/tft/activation）；需同时安装 Prep Builder 与 Desktop。
- 填表：Business Email 填常用邮箱，Organization 填 emlyon business school，其他业务信息可估算。
- 先装为免费试用，再用产品密钥激活；密钥：`TCIO-0A9C-ED70-01BF-F617`（课程整班有效期内使用）。
- 已装试用版：Help 菜单 → Manage Product Keys 添加许可证密钥。

---

## 8. 课堂练习与作业

> 以下三份 docx 与一份工作坊 docx 共用同一个教学案例：**FCI 中法国际教育中心（上海）**——用关系数据库替代 Excel，管理学生（Students）、课程（Courses）、教师（Instructors）与选课/排课记录（Course_Assignments）。

### 8.1 `1. Class excercise question SELECT with WHERE.docx`

**讲什么**：FCI 学院库的 SELECT + WHERE 专项练习，35 题分基础（1–15）、中级（16–25）、高级（26–35）；文档末尾附完整建库建表与样例插入脚本，前 5 题已给解答示范。

**原子知识点：案例 schema（附在文档 SQL 脚本中）**
- **Students**：student_id 主键自增、student_code 唯一非空、full_name、gender ENUM('Male','Female')、date_of_birth、nationality、id_number 唯一、wechat_id、phone_number、enrollment_date、current_level ENUM('A1'…'C1')。
- **Courses**：course_id 主键自增、course_code 唯一非空、course_name、language_level ENUM、course_hours、fee_amount DECIMAL(10,2)、start_date、end_date、schedule_info、max_capacity、is_active BOOLEAN DEFAULT TRUE。
- **Instructors**：instructor_id 主键自增、employee_code 唯一非空、full_name、nationality、specialization、hire_date、phone_number、email、monthly_salary DECIMAL(10,2)、is_active。
- **Course_Assignments**：assignment_id 主键自增、course_id / instructor_id / student_id（分别外键引用 Courses / Instructors / Students）、enrollment_date、final_grade DECIMAL(4,2)、attendance_rate DECIMAL(5,2)。

**原子知识点：题目覆盖的查询技术**
- 等值与多条件：`WHERE nationality='Chinese'`；`AND` 组合性别+薪资；`OR` 组合级别/费用条件。
- 范围：`fee_amount > 3000`；`BETWEEN '2024-03-01' AND '2024-03-31'`；`max_capacity BETWEEN 10 AND 20`；费用 2500–4000。
- 模式匹配：姓名以 'Li' 开头 `LIKE 'Li%'`；姓名含 'Wang'；WeChat ID 含 '88'；电话以 '+86-138' 开头；课程名含 'Intermediate'；课程名不含 'Beginner'。
- NULL 处理：WeChat ID 缺失（`IS NULL`）；不等值 `!=` / `<>`；`NOT IN`。
- 日期推演：2023 年录用；2000 年后出生；1990 年代出生；周末（周六/周日）入学；工作日出生；季度末录用；课程在 2024 年 7 月前结束。
- 数值推演：容量为奇数（取模 `% 2`）；薪资以 '000' 结尾；身份证号恰好 18 字符（`LENGTH`/`CHAR_LENGTH`）。
- 复合条件：中国籍且五月出生；三月开课且容量 >15；A1 级别 AND 活跃 AND 费用 <3000；法国籍 OR C1 级别；非中国籍；恰好 60 课时；薪资 ≠ 25000。

**⚠️ 易错点**
- `LIKE` 中 `%` 是多字符、`_` 是单字符；「以…开头」用 `X%`，不要写成 `%X`。
- 判断 NULL 只能用 `IS NULL / IS NOT NULL`，不能用 `= NULL`。
- ENUM 列比较时取值须与枚举列表完全一致（大小写、拼写）。

### 8.2 `1. Class excercise question DML.docx`

**讲什么**：FCI 学院库 DML 专项——INSERT 10 题、UPDATE 10 题、DELETE 10 题；前 5 题已给解答；题目模拟真实教务数据维护场景。

**原子知识点：INSERT 题型**
- 单行插入：指定列清单 + VALUES；多列一次插入多行（逗号分隔多组 VALUES）。
- 缺省/NULL 处理：留空联系方式时对应列写 NULL；最小信息插入（其余字段 NULL）。
- 日期函数：选课日期用 `CURDATE()` 取当天。
- 示例：插入新学生 Chen Wei（STU2024004, Male, 2001-07-15, Chinese, A2）；新课程 FR-A1-02；新教师 Liu Mei；一条语句插入三名学生；把学生 1 选入课程 2、教师 1、当天日期。

**原子知识点：UPDATE 题型**
- 按主键定位单行修改：学生级别 A2→B1；课程费用 +10%；教师加薪 2000 RMB；改电话；延长课程结束日期；考勤 95%；激活课程；改研究方向；改级别；批量替换邮箱域名（`@fci.edu.cn` → `@fci-institute.cn`，限定 instructor_id=1）。
- 纪律：每条 UPDATE 只作用目标行，WHERE 必须精准（用主键）。

**原子知识点：DELETE 题型**
- 按主键删除指定学生；条件复合删除（课程 ID 5 **且** 状态为 inactive 才删）；删除指定选课记录；其余题目沿教务场景展开（删除未选课记录、停用课程关联等）。

**⚠️ 易错点**
- UPDATE / DELETE 前先 SELECT 同条件确认影响行数；邮箱域名替换用 REPLACE() 并限定行。
- 外键约束下，删除被引用主表记录可能被阻止，需先处理子表记录。

### 8.3 `1. Class excercise nested queries (Q&A).docx`

**讲什么**：FCI 学院库子查询专项（**不使用 JOIN**）：10 类标准子查询模式各配业务任务与预期输出；另列 10 个业务问题，要求先做问题分解再写嵌套子查询；文档附完整解答。

**原子知识点：10 类子查询模式**
1. **单值子查询**：找晚于系统最早入学日期入学的学生（外层 `>` 内层 `MIN(enrollment_date)`）。
2. **IN 子查询**：找至少有一名学生选课的课程（课程号在选课表子查询列表中）。
3. **SELECT 子句中的子查询**：显示每名学生姓名、入学日期，以及全体学生平均入学日期作对照。
4. **相关子查询**：找考勤率高于其所在课程平均考勤的学生（内层引用外层学生/课程）。
5. **NOT IN 子查询**：找当前未授任何课程的教师。
6. **EXISTS 子查询**：找至少有一门课最终成绩 >85 的学生。
7. **双重嵌套子查询**：找学费最高的课程（外层 → 课程表 → 内层 MAX(fee)）。
8. **多条件子查询**：找选修了高于平均学费课程的学生及其课程。
9. **复杂相关子查询**：找薪资高于活跃教师平均薪资的教师。
10. **三重嵌套子查询**：找所有课程中最终成绩最高的学生（学生 → 选课 → MAX(grade) 三层嵌套）。

**原子知识点：10 个业务问题与分解步骤**
- High-Performing Students：先求全体平均成绩，再找高于平均者；
- Underutilized Courses：先查有学生的课程 ID，再找不在该列表中的课程；
- Salary Benchmarking：先求教师平均月薪，再找高于平均者；
- Popular Course Levels：统计各级别人数，找高于平均报名量的级别；
- Attendance Issues：先求平均考勤，再找低于平均的学生；
- Premium Course Enrollment：先求平均学费，再找选修高学费课程的学生；
- New Instructor Assignments：先查已排课教师 ID，再找不在列表中的教师；
- Student Retention Analysis：先找最早入学日期，再找其后入学的学生；
- Course Price Positioning：先求最高学费，再定位该课程；
- Top Performer Recognition：先求最高成绩，再找获奖学生。

**⚠️ 易错点**
- 题目要求**不用 JOIN**：连接关系通过子查询的 IN/比较符完成；解答中 `Students s, Course_Assignments ca WHERE s.student_id=ca.student_id` 属于旧式等值连接写法，考试时按题目要求选择实现。
- 相关子查询逐行执行，数据量大时注意性能；单值结果用比较符、多值结果用 IN/EXISTS。

### 8.4 `Group Activity 2 – Design to SQL Workshop(1).docx`

**讲什么**：5 人小组、45 分钟工作坊：把 Group Activity 1 的设计稿（实体、列、键）落成 SQL——只用 `CREATE DATABASE`、`USE`、`CREATE TABLE`、`ALTER TABLE`（纠错用）、`INSERT INTO ... VALUES`；**尚未学** SELECT、JOIN、UPDATE、DELETE；产出 `teamname_activity2.sql` 与填好的工作表；规则：先自己建，最后才看模板对比。

**原子知识点：工作坊步骤**
- **A 复盘设计稿**：数表数量；逐表检查是否齐全要素；确定最重要的表（通常是 Students、Courses 或选课表）。
- **B 建库**：`CREATE DATABASE FCI_Institute; USE FCI_Institute;`，确认无报错。
- **C 表创建顺序**：若某表使用另一表的 ID，被引用表必须先建。
- **D 类型与键**：只用简单类型——`int`（ID、年龄、课时、容量）、`varchar(50/100)`（姓名、编号、电话、级别）、`date`（出生日期、开课/入职日期）；每表必须有 `PRIMARY KEY`、一个 `UNIQUE` 列（如 student_code）；列名不含空格。
- **E 全部设计转 SQL**：把设计稿每张表写成 CREATE TABLE；架构师检查。
- **F 样例数据**：每表至少插入 3 行，使用中法姓名与 A1–C1 级别；按父表优先顺序插入。
- **G 对比反思**：与模板表（Students / Courses / Instructors / Course_Assignments）对照：表名、列名、唯一键列、创建/插入顺序、类型使用、主键书写是否一致；不复制模板，只比较。

**⚠️ 易错点**
- 建表与插数都要**父表在前、子表在后**：先 Students/Courses/Instructors，最后 Course_Assignments（三张外键都依赖它们）。
- 外键引用顺序错、列名带空格、漏主键/唯一约束是本活动最常见扣分项。

---

## 9. 期中试卷（A / B 两套，含答案）

### 9.1 `Question_with_Answers-2025mid_term_SET_A(updated).docx`
### 9.2 `Question_with_Answers-2025mid_term_SET_B(updated).docx`

**讲什么**：2025 期中闭卷纸质考试两套平行试卷（SET A / SET B），各 40 道单选、每题 1 分、无倒扣分、总分 40；文档含答案；卷首为学术诚信承诺（禁止电子设备、AI 工具与未经授权辅助）。

**试卷结构（两卷一致）**
- **Section A：Database Fundamentals（Q1–10）**：DBMS 全称与用途；原始事实到信息的处理；文件系统的缺点（冗余、不一致、隔离 vs 易共享）；信息处理循环阶段（输入/处理/输出/存储）；RDBMS 中负责持久化与物理存储的组件；ETL 目的；相关记录集合称表/元组/字段/属性；索引的优化访问路径作用；DBA 职责；删除表的 SQL 命令（DROP vs DELETE）。
- **Section B：Data Modeling & Design（Q11–20）**：DFD 符号（圆圈=过程、矩形=外部实体、平行线=数据存储、箭头=数据流）；ER 符号（矩形=实体、菱形=关系、椭圆=属性）；关系基数（1:1 / 1:M / M:1 / M:M 判别，如学生-课程、部门-员工、客户-产品）；主键/外键/候选键/超键辨析；规范化目的（减少冗余）；消除传递依赖的范式（3NF）；消除部分依赖的范式（2NF）。
- **Section C：SQL – Data Definition Language（Q21–30）**：CREATE DATABASE / CREATE TABLE 语法；姓名用 VARCHAR、金额用 DECIMAL；NOT NULL / UNIQUE / PRIMARY KEY / CHECK 约束作用；ALTER TABLE 加列；DROP COLUMN 删列；TRUNCATE 与 DELETE 区别；永久移除全表记录的命令。
- **Section D：Advanced & Application Questions（Q31–40）**：进阶与应用题，覆盖 DML/DQL、子查询、JOIN、函数与数据清洗场景（两卷题目平行、选项顺序不同）。

**⚠️ 易错点**
- 符号对照题：DFD 与 ER 的图形符号不要串（DFD 过程是圆/椭圆、ER 实体是矩形）。
- 命令分类：`DROP` 删表结构（DDL）、`DELETE` 删行（DML）、`TRUNCATE` 清空表（DDL）；`ALTER` 改结构、`UPDATE` 改数据。
- 范式对应：1NF 原子性、2NF 消部分依赖、3NF 消传递依赖；考题常反向提问「消除 X 依赖的是第几范式」。

---

## 10. 数据集与练习数据库

### 10.1 `HIT SQL Db.sql`（约 141 MB，**未纳入仓库**）

**讲什么**：课程主练习数据库的 MySQL 导出脚本；脚本头注明 *MySQL Class Practices. Multiple Databases*（HIT, November 2026, Dr. Rodreck DAVID, emlyon）。导入后含 **3 个数据库**、多张课程练习表；脚本中 DDL 与 DML 已完成，课堂上用 DQL 查询与清洗。

> **入库说明**：该文件约 141 MB，超过 GitHub 单文件 100 MB 硬限制且大文件上传网络不稳定，因此**未纳入本仓库**；以下库表清单根据原脚本整理，供复习与本地导入对照。数据库本体请从课程原始压缩包中提取后在本地 MySQL 导入。

**库表清单（按脚本 CREATE 语句整理）**
- **数据库 `Chinook`**（经典音乐商店示例库）：`Album`、`Artist`、`Customer`、`Employee`、`Genre`、`Invoice`、`InvoiceLine`、`MediaType`、`Playlist`、`PlaylistTrack`、`Track`。用于 JOIN、分组计数、播放列表-曲目关联等练习。
- **数据库 `movies`**（电影评分/元数据示例库）：`movies`、`links`、`metadata`、`movie_desc`、`movie_descr`、`ratings`、`tags`、`opus`、`dataclothe` 等；用于子查询、聚合评分、标签与链接分析。
- **数据库 `athlete_events`**（奥运会运动员记录示例库，含多份清洗前后变体表）：`bis`、`bisbis`、`data`、`databis`、`databiss`、`dataraaere`、`dataraere`、`datare`、`datarere`、`datawinter`、`datawinter2014`；用于数据清洗、分组、去重与变体对比练习。

**⚠️ 易错点**
- 文件很大，本机导入耗时较长；执行前先通读脚本；导入时外键检查、字符集、SQL 模式等由脚本头部 `/*!...*/` 语句设置。
- 本仓库未收录该文件（超过 GitHub 100 MB 限制）；如需使用，从课程原始压缩包提取并在本机 MySQL 导入，仓库内仅保留其结构与库表清单说明。

### 10.2 `S7_practice_db.sql`

**讲什么**：Session 7 配套的小型「脏数据」练习库脚本：执行后生成 schema `s7_practice`，含 4 张故意做脏的表；**不要用 UPDATE 修数据**——课程要求用查询（DQL）完成清洗演示；重复执行脚本可把数据重置回初始状态。

**原子知识点**
- **运行方式**：MySQL Workbench → File › Open SQL Script 选择本文件 → 闪电图标 Execute all（Ctrl+Shift+Enter）→ 刷新 SCHEMAS 面板可见 `s7_practice`；要求 MySQL 8.0 或更高（用到 CTE、窗口函数、`REGEXP_REPLACE`）；版本检查 `SELECT VERSION();`。
- **表与预期行数**：`customers_raw` 12 行、`orders` 14 行、`employees` 8 行、`products_raw` 8 行；脚本附 UNION ALL 行数核对查询。
- **埋入的脏数据类型**：首尾多余空格、大小写混用、`'N/A'` 与文本型 `NULL`、重复记录、价格存为文本、日期存为文本、库存负数量、一条孤立订单（orphan order，违反参照完整性）。
- **customers_raw 字段**：customer_id 主键、full_name、email、city、phone、signup_date（文本，多为 DD/MM/YYYY）、last_login_unix（Unix 时间戳，1970-01-01 UTC 起秒数）。

**⚠️ 易错点**
- 文本型日期与 Unix 时间戳需要转换后才能比较/分组；文本价格需 CAST/DECIMAL 转换后才能求和。
- 孤立订单用于参照完整性与 JOIN 结果讨论（LEFT JOIN 保留无匹配行）。

### 10.3 `subquery_practise.sql`

**讲什么**：子查询示例库脚本：创建 `subquery_examples` 数据库与 `Employees`（employee_id 主键、name、department_id、salary DECIMAL(10,2)）、`Departments`（department_id 主键、department_name、budget DECIMAL(12,2)）两表并插入样例数据；配合 Advanced DML 1 课件的 5 个子查询示例使用。

**⚠️ 易错点**：脚本开头 DROP TABLE IF EXISTS 可重复执行；外键在本示例中未强制，演示重点是子查询写法而非约束。

### 10.4 `Practice 2 - Session 8.sql` 与 `Practice 2 - Session 8 Solutions.sql`

**讲什么**：Session 8 课后练习与参考答案，基于 Chinook 的 PlaylistTrack / Playlist / Album / Artist / Genre / Track 等表。

**空白习题覆盖（Practice 2 - Session 8.sql）**
- Exercise 1：① 探查 PlaylistTrack；② 统计每个播放列表的曲目数，按曲目数降序；③ 只显示曲目数 >100 的播放列表；④ 曲目数 >100 且 PlaylistId 为偶数（提示：取模 `%` 判断奇偶，`%` 返回除法余数）；⑤ INNER JOIN 连接 PlaylistTrack 与 Playlist；⑥ 连接后去除重复列；⑦ INNER JOIN Album 与 Album 对应 Artist 并去重；⑧ 用表别名（AS）缩写 PlaylistTrack × Playlist 查询，并对 Artist × Album 继续练习；⑨ 显示每个播放列表的曲目数及播放列表名称，用别名缩写。
- Exercise 2：⑩ 统计每种流派（Genre）的专辑数量；后续题目继续多表 JOIN 与业务问题查询。

**答案要点（Solutions.sql）**
- 分组计数：`SELECT PlaylistId, COUNT(TrackId) AS Nb_Track FROM PlaylistTrack GROUP BY PlaylistId ORDER BY Nb_Track DESC;`
- 组过滤：`GROUP BY ... HAVING Nb_Playlist > 213 ...`；奇偶判断 `PlaylistId % 2 != 0`。
- LEFT JOIN 补曲目名与作曲家：`PlaylistTrack PT LEFT JOIN Track TR ON PT.TrackId = TR.TrackId`。
- 注意：答案脚本头部 `USE movies;` 与习题注释（Chinook）存在库名口径差异；执行时按实际表所在数据库调整。

**⚠️ 易错点**
- 分组后筛选用 HAVING；`COUNT(TrackId)` 与 `COUNT(*)` 在此场景的 NULL 差异。
- 多表同名列必须限定表别名；去重列指 SELECT 中不要重复输出两表的相同键列。

### 10.5 `Superstore.csv`

**讲什么**：Session 11 Tableau Desktop 实操数据集：超级商店订单明细，**分号分隔**（非逗号），9994 行、21 列。

**字段清单**：Category（类别）、City（城市）、Country/Region（国家/地区）、Customer Name（客户姓名）、Manufacturer（制造商）、Order Date（订单日期）、Order ID（订单号）、Postal Code（邮编）、Product Name（产品名）、Region（地区）、Segment（客户细分）、Ship Date（发货日期）、Ship Mode（发货方式）、State（州/省）、Sub-Category（子类别）、Discount（折扣，百分比）、Number of Records（记录数）、Profit（利润，带货币符号文本）、Profit Ratio（利润率，百分比文本）、Quantity（数量）、Sales（销售额，带货币符号文本）。

**⚠️ 易错点**
- 分隔符是分号；导入 Tableau/Excel 时若按逗号解析会得到单列，需指定分号分隔。
- Sales、Profit 带 `$` 与 Profit Ratio、Discount 带 `%`，是文本而非数值；分析求和/比率前需清洗转型（对应 Session 10 清洗概念）。

### 10.6 `Retail Dataset.zip`

**讲什么**：Session 10 零售清洗实操配套数据，目录 `Dataset/`：
- `Orders Central/Orders_Central.csv`；
- `Orders South/`：`orders_south_2015.csv`、`2016`、`2017`、`2018` 四个按年份分文件；
- `Orders East/Orders_East.xlsx`；
- `Orders West/Orders_West.csv`；
- `Return Reasons/return_reasons_new.xlsx`；
- `Null Values/Null Values.xlsx`；
- `State Names.csv`（州缩写与全称对照，用于修复 West 州缩写问题）。
- 压缩包内另有 macOS 产生的 `__MACOSX` 与 `.DS_Store` 垃圾文件，与课程内容无关。

**⚠️ 易错点**：南部数据按年份拆成多文件，Prep 中用通配 Union 合并；各文件字段名、类型、日期格式、单位不一致，须先审计再清洗（见 7.1）。

### 10.7 `Online_Store Dataset.zip`

**讲什么**：最终项目配套数据，目录 `Online_Store Dataset/`：
- `US/`：`US_online_store_1.xlsx`、`US_online_store_2.xlsx`、`US_online_store_3.csv`；
- `France/`：`France_online_store_1.xlsx`、`France_online_store_2.csv`；
- `UK/`：`UK_online_store_customer_data.xlsx`。
- 同样含 `__MACOSX` 垃圾文件。时间字段均为 UTC，无需时区转换（见 7.3）。

---

## 11. 本地复现环境与操作步骤

1. **安装 MySQL 8.0 与 MySQL Workbench**：按 `Weekend Homework -MySQL Workbench Setup.pdf` 完成；先装 VC++ Redistributable 2019 与 .NET Framework 4.5.2；记住 root 密码，服务名 MySQL80。
2. **安装 Tableau Prep Builder 与 Tableau Desktop**：按 `Tableau Prep Installation Instructions.pdf` 下载并用课程密钥激活。
3. **导入练习数据库**（按顺序）：
   - 先执行 `S7_practice_db.sql`，核对 12 / 14 / 8 / 8 行；
   - 再按需执行 `subquery_practise.sql`；
   - （可选，本地）完整课程主库 `HIT SQL Db.sql` 未随仓库提供，需要时从课程原始压缩包提取并导入；导入前通读脚本，耗时较长。
4. **跟做课堂练习**：
   - SELECT/WHERE：对照 8.1 文档末尾建表脚本建 FCI 库，再做 35 题；
   - DML：做 8.2 的 INSERT / UPDATE / DELETE；
   - 子查询：运行 10.3 示例库后对照 8.3 的 10 类模式；
   - JOIN 练习：在 Chinook 上做 10.4 空白题，再核对 Solutions。
5. **Tableau 实操**：用 `Retail Dataset.zip` 跟做 7.1 清洗流程；用 `Superstore.csv` 跟做 7.2 可视化；最终项目用 `Online_Store Dataset.zip` 按 7.3 交付四件成果。
6. **复习考试**：按 9.1 / 9.2 两套期中卷自测；知识点速查见第 12 节。

---

## 12. 知识点速查附录

> 全课程涉及的 MySQL 关键字、命令、子句、连接类型、内置函数与数据类型，按模块分组并标注「脚本实操 / 课件提及」，见 [`MySQL关键字清单.md`](./MySQL关键字清单.md)；每个关键字命中的完整 SQL 语句、PDF 知识点页块、练习题整题与参考答案、期中试卷题干与正确答案（注明出处文件和课件页码），英文原文附中文对照，SQL 语句、关键字、表名和字段名保持原样，见 [`MySQL关键字用法示例.md`](./MySQL关键字用法示例.md)。
>
> 中文-only 复习手册：[`MySQL中文复习手册.pdf`](./MySQL中文复习手册.pdf)；LaTeX 源文件为 [`mysql-chinese-review.tex`](./mysql-chinese-review.tex)。手册只保留中文知识点、出处与 SQL 示例，按一个知识点一条项目符号排版。

### 12.1 SQL 子语言速查

| 子语言 | 全称 | 典型命令 | 作用 |
| --- | --- | --- | --- |
| DDL | Data Definition Language | CREATE、ALTER、DROP、TRUNCATE、RENAME、COMMENT | 定义/修改数据库对象结构（库、表、索引、视图） |
| DML | Data Manipulation Language | INSERT、UPDATE、DELETE、MERGE、CALL、LOCK TABLE | 表内数据的增、改、删 |
| DQL | Data Query Language | SELECT | 读取与检索数据（含 WHERE、GROUP BY、HAVING、ORDER BY、聚合） |
| TCL | Transaction Control Language | COMMIT、ROLLBACK、SAVEPOINT、SET | 事务边界与回滚 |
| DCL | Data Control Language | GRANT、REVOKE | 访问权限授予与撤销 |

### 12.2 规范化速查

| 范式 | 解决的问题 | 判别要点 |
| --- | --- | --- |
| 1NF | 重复组 / 多值属性 | 每列原子值、同域、列名唯一、顺序无关 |
| 2NF | 部分函数依赖 | 消除非键属性对复合主键一部分的依赖（通常拆表） |
| 3NF | 传递依赖 | 消除非键属性对另一非键属性的依赖 |
| BCNF / 4NF / 5NF | 更高级异常与多值依赖 | 课程仅提及，不要求掌握 |

### 12.3 JOIN 类型速查

| JOIN 类型 | 保留行 | 不匹配处 |
| --- | --- | --- |
| INNER JOIN | 两表均满足连接条件的行 | 不出现 |
| LEFT JOIN | 左表全部 + 右表匹配行 | 右表列为 NULL |
| RIGHT JOIN | 右表全部 + 左表匹配行 | 左表列为 NULL |
| FULL OUTER JOIN | 两表全部（MySQL 需 LEFT + UNION + RIGHT 模拟） | 缺失侧为 NULL |
| CROSS JOIN | 笛卡尔积，无连接条件 | — |
| SELF JOIN | 表与其自身连接（别名区分） | — |

### 12.4 课程 Session ↔ 课件对照（以讲义实际内容为准）

| 阶段 | 主题 | 对应文件 |
| --- | --- | --- |
| Session 1 | 组织中的数据、信息系统、数据库基础 | Fundamentals of Information Systems、Foundations of Databases |
| Session 2 | 概念建模、ER 图、键与基数 | DataModeling |
| Session 3 | 用 SQL 建库：DDL、数据类型、键 | DDL、Group Activity 2 工作坊 |
| Session 4 | SELECT 基础、过滤排序、聚合入门 | Data Query Language with SQL、SELECT/WHERE 练习 |
| Session 5 | 完整 SELECT、条件与聚合、子查询入门 | Data Manipulation Language（DML 练习）、Advanced DML 1 |
| Session 6 | 合并/转型、子串、JOIN 入门 | Advanced-Data Manipulation 1、subquery_practise.sql |
| Session 7 | SQL 数据清洗、WHERE/HAVING、脏数据练习库 | Session 7（含 Solutions）、S7_practice_db.sql |
| Session 8 | JOIN 深入、高级子查询、CTE | Session 8、Practice 2 - Session 8(.sql / Solutions.sql) |
| Session 9 | 建模复习、规范化 1NF–3NF | Session 9 Advanced Database Modelling |
| Session 10 | Tableau Prep 数据管道与清洗实操 | Session 10、Session 10 - Tableau Prep Practicals、Retail Dataset.zip |
| Session 11 | Tableau Desktop 分析与可视化 | Session 11 Practice Guide、Superstore.csv |
| Final | 小组清洗管道 + 分析仪表盘 + 汇报 | Final Project 任务书、Online_Store Dataset.zip |

---

## 13. 仓库工程说明

### 13.1 目录结构

```
lesson-repo/
├── README.md                     # 本说明（中文，文件级 + 原子知识点拆解）
└── lesson/                       # 原始课程资料（保持压缩包内目录结构）
    ├── *.pdf / *.docx / *.sql / *.csv / *.zip
    └── HIT SQL Db.sql            # 141 MB，未入库（见 13.2）
```

### 13.2 大文件未入库说明

- `HIT SQL Db.sql` 约 141 MB，超过 GitHub 单文件 100 MB 硬限制，且实测大文件上传网络不稳定，因此**未纳入本仓库**。
- 10.1 节保留了该脚本内含的 3 个数据库与全部表清单，供复习对照；数据库本体请从课程原始压缩包提取后在本地 MySQL 导入。
- 其余 33 个文件均为普通 Git 对象，无 LFS 依赖，克隆后即可直接使用。

### 13.3 其他说明

- `Syllabus.pdf` 与 `Syllabus(3).pdf` 为重复副本，README 已合并说明。
- 两个数据压缩包内的 `__MACOSX` 目录与 `.DS_Store` 为 macOS 系统垃圾文件，未单独清理，解压时可忽略。
- 仓库未包含任何个人身份信息；试卷与练习答案仅供本人复习使用，遵守课程学术诚信规定。

## HTML 讲解版

- 目录页：[`html/index.html`](./html/index.html)
- 15 个章节 HTML 按“学生成绩查询”小项目展开：每章先遇到一个项目任务，再在需要时引出 SQL 语法，最后用章节测验证明掌握；原有知识点不删减。
- 练习统一复用 `student`、`course`、`enrollment` 三张表和固定样例学生/课程/选课记录；页面附最小样例表和可复制的测试数据 SQL。
- 目录页和章节页通过浏览器 localStorage 记录章节完成、已掌握测验题、错题待巩固和下一步推荐；进度只保存在本机。
- SQL 示例带中文行内注释，代码使用黑色便于离线阅读；第 9 章及之后与项目任务关系较弱的流程动画已删除，JOIN 等仍保留必要图解。综合复习页见 [`html/16-integrated-review.html`](./html/16-integrated-review.html)。
- 概念篇目录：[`html/concepts/index.html`](./html/concepts/index.html)，共 11 个学生向静态页面，覆盖信息系统、DFD、关系模型、键、ER 模型、表转换、规范化、ETL/数据清洗和 BI 可视化；使用独立的 localStorage 进度键记录概念测验结果。
