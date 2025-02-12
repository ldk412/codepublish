-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (c.id1) 的查询计划和结果
-- @owner: zhouwen 
--step1：创建表；expect：成功
DROP TABLE IF EXISTS table_c;

CREATE TABLE table_c (
    id1 INT,
    id2 INT,
    id3 INT,
    column1 TEXT,
    column2 TEXT,
    PRIMARY KEY (id1, id2, id3)
);

INSERT INTO table_c (id1, id2, id3, column1, column2) VALUES
(1, 1, 1, 'C1', 'Value1'),
(1, 1, 2, 'C1', 'Value2');

--step2：执行 EXPLAIN；expect：成功
EXPLAIN SELECT DISTINCT ON (c.id1) c.id1, COUNT(DISTINCT c.column1) FROM table_c c GROUP BY c.id1;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (c.id1) c.id1, COUNT(DISTINCT c.column1) FROM table_c c GROUP BY c.id1;

--step4：清理环境；expect：成功
DROP TABLE table_c;
--