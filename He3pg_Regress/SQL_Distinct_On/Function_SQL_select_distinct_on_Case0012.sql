-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (c.id1, c.id2, c.id3) 的查询计划和结果
-- @owner: zhouwen 
--step1：创建表；expect：成功
DROP TABLE IF EXISTS table_c;
DROP TABLE IF EXISTS table_a;

CREATE TABLE table_c (
    id1 INT,
    id2 INT,
    id3 INT,
    column1 TEXT,
    column2 TEXT,
    PRIMARY KEY (id1, id2, id3)
);

CREATE TABLE table_a (
    id SERIAL PRIMARY KEY,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    column4 TEXT,
    column5 TEXT
);

INSERT INTO table_c (id1, id2, id3, column1, column2) VALUES
(1, 1, 1, 'C1', 'Value1'),
(1, 1, 2, 'C1', 'Value2');

INSERT INTO table_a (column1, column2, column3, column4, column5) VALUES
('A1', 'Value1', 'X1', 'Y1', 'Z1'),
('A1', 'Value2', 'X1', 'Y2', 'Z2');

--step2：执行 EXPLAIN；expect：成功
EXPLAIN SELECT DISTINCT ON (c.id1, c.id2, c.id3) c.*, a.column1 FROM table_c c JOIN table_a a ON c.id1 = a.id ORDER BY c.id1, c.id2, c.id3;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (c.id1, c.id2, c.id3) c.*, a.column1 FROM table_c c JOIN table_a a ON c.id1 = a.id ORDER BY c.id1, c.id2, c.id3;

--step4：清理环境；expect：成功
DROP TABLE table_c;
DROP TABLE table_a;
--