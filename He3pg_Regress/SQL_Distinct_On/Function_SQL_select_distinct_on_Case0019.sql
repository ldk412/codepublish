-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (column1, column2, id1, id2, id3) 的查询计划和结果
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
EXPLAIN SELECT DISTINCT ON (column1, column2, id1, id2, id3) * FROM table_c ORDER BY column1, column2, id1, id2, id3;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (column1, column2, id1, id2, id3) * FROM table_c ORDER BY column1, column2, id1, id2, id3;

--step4：清理环境；expect：成功
DROP TABLE table_c;
--