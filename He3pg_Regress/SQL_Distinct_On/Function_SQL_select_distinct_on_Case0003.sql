-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (id1, id2, column1) 的查询计划和结果
-- @owner: zhouwen 
--step1：创建表；expect：成功
DROP TABLE IF EXISTS table_b;
CREATE TABLE table_b (
    id1 INT,
    id2 INT,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    PRIMARY KEY (id1, id2)
);

INSERT INTO table_b (id1, id2, column1, column2, column3) VALUES
(1, 1, 'B1', 'Value1', 'X1'),
(1, 2, 'B1', 'Value2', 'X2'),
(2, 1, 'B2', 'Value1', 'X1'),
(2, 2, 'B2', 'Value2', 'X2');

--step2：执行 EXPLAIN；expect：成功
EXPLAIN SELECT DISTINCT ON (id1, id2, column1) * FROM table_b ORDER BY id1, column1, id2;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (id1, id2, column1) * FROM table_b ORDER BY id1, column1, id2;

--step4：清理环境；expect：成功
DROP TABLE table_b;
--