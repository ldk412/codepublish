-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (b.id2, c.column1, b.id1) 的查询计划和结果
-- @owner: zhouwen 
--step1：创建表；expect：成功
DROP TABLE IF EXISTS table_b;
DROP TABLE IF EXISTS table_c;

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

INSERT INTO table_b (id1, id2, column1, column2, column3) VALUES
(1, 1, 'B1', 'Value1', 'X1'),
(1, 2, 'B1', 'Value2', 'X2');

INSERT INTO table_c (id1, id2, id3, column1, column2) VALUES
(1, 1, 1, 'C1', 'Value1'),
(1, 1, 2, 'C1', 'Value2');

--step2：执行 EXPLAIN；expect：成功
EXPLAIN SELECT DISTINCT ON (b.id2, c.column1, b.id1) b.*, c.* FROM table_b b JOIN table_c c ON b.id1 = c.id1 AND b.id2 = c.id2 WHERE b.column1 LIKE 'B%' ORDER BY b.id2, c.column1, b.id1;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (b.id2, c.column1, b.id1) b.*, c.* FROM table_b b JOIN table_c c ON b.id1 = c.id1 AND b.id2 = c.id2 WHERE b.column1 LIKE 'B%' ORDER BY b.id2, c.column1, b.id1;

--step4：清理环境；expect：成功
DROP TABLE table_b;
DROP TABLE table_c;
--