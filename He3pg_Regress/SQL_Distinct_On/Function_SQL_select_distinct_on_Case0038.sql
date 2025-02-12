-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (a.column1, b.column3, c.column1) 的查询计划和结果
-- @owner: zhouwen 
--step1：创建表；expect：成功
DROP TABLE IF EXISTS table_a;
DROP TABLE IF EXISTS table_b;
DROP TABLE IF EXISTS table_c;

CREATE TABLE table_a (
    id SERIAL PRIMARY KEY,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    column4 TEXT,
    column5 TEXT
);

CREATE TABLE table_b (
    id1 INT,
    id2 INT,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    PRIMARY KEY (id1, id2)
);

CREATE TABLE table_c (
    id1 INT,
    id2 INT,
    id3 INT,
    column1 TEXT,
    column2 TEXT,
    PRIMARY KEY (id1, id2, id3)
);

INSERT INTO table_a (column1, column2, column3, column4, column5) VALUES
('A1', 'Value1', 'X1', 'Y1', 'Z1'),
('A1', 'Value2', 'X1', 'Y2', 'Z2');

INSERT INTO table_b (id1, id2, column1, column2, column3) VALUES
(1, 1, 'B1', 'Value1', 'X1'),
(1, 2, 'B1', 'Value2', 'X2');

INSERT INTO table_c (id1, id2, id3, column1, column2) VALUES
(1, 1, 1, 'C1', 'Value1'),
(1, 1, 2, 'C1', 'Value2');

--step2：执行 EXPLAIN；expect：成功
EXPLAIN SELECT DISTINCT ON (a.column1, b.column3, c.column1) a.*, b.*, c.* FROM table_a a JOIN table_b b ON a.id = b.id1 JOIN table_c c ON b.id1 = c.id1 AND b.id2 = c.id2 ORDER BY a.column1, b.column3, c.column1;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (a.column1, b.column3, c.column1) a.*, b.*, c.* FROM table_a a JOIN table_b b ON a.id = b.id1 JOIN table_c c ON b.id1 = c.id1 AND b.id2 = c.id2 ORDER BY a.column1, b.column3, c.column1;

--step4：清理环境；expect：成功
DROP TABLE table_a;
DROP TABLE table_b;
DROP TABLE table_c;
--