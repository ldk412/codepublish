-- @testpoint: Regress, Function, SQL_select_distinct, 执行 DISTINCT 查询（多表 JOIN，多列）
-- @owner: zhouwen 
--step1：创建表并插入数据；expect：成功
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
(1, 2, 'B1', 'Value2', 'X2'),
(2, 1, 'B2', 'Value1', 'X1'),
(2, 2, 'B2', 'Value2', 'X2');

INSERT INTO table_c (id1, id2, id3, column1, column2) VALUES
(1, 1, 1, 'C1', 'Value1'),
(1, 1, 2, 'C1', 'Value2'),
(1, 2, 1, 'C2', 'Value1'),
(1, 2, 2, 'C2', 'Value2');

--step2：执行 DISTINCT 查询（多表 JOIN，多列）；expect：成功
EXPLAIN SELECT DISTINCT b.column2, c.id3 FROM table_b b JOIN table_c c ON b.id2 = c.id2;
SELECT DISTINCT b.column2, c.id3 FROM table_b b JOIN table_c c ON b.id2 = c.id2;

--step3：清理环境；expect：成功
DROP TABLE table_b;
DROP TABLE table_c;
--