-- @testpoint: Regress, Function, SQL_select_distinct_on, 测试 SELECT DISTINCT ON (a.column4) 的查询计划和结果
-- @owner: zhouwen 
--step1：创建表；expect：成功
DROP TABLE IF EXISTS table_a;

CREATE TABLE table_a (
    id SERIAL PRIMARY KEY,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    column4 TEXT,
    column5 TEXT
);

INSERT INTO table_a (column1, column2, column3, column4, column5) VALUES
('A1', 'Value1', 'X1', 'Y1', 'Z1'),
('A1', 'Value2', 'X1', 'Y2', 'Z2');

--step2：执行 EXPLAIN；expect：成功
EXPLAIN SELECT DISTINCT ON (a.column4) a.* FROM table_a a WHERE a.column5 LIKE 'Z%' ORDER BY a.column4;

--step3：执行 SELECT；expect：成功
SELECT DISTINCT ON (a.column4) a.* FROM table_a a WHERE a.column5 LIKE 'Z%' ORDER BY a.column4;

--step4：清理环境；expect：成功
DROP TABLE table_a;
--