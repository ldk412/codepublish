-- @testpoint: Regress, Function, SQL_select_distinct, 执行 DISTINCT 查询（子查询，COALESCE）
-- @owner: zhouwen 
--step1：创建表并插入数据；expect：成功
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
('A1', 'Value2', 'X1', 'Y2', 'Z2'),
('A2', 'Value1', 'X2', 'Y1', 'Z1'),
('A2', 'Value2', 'X2', 'Y2', 'Z2');

--step2：执行 DISTINCT 查询（子查询，COALESCE）；expect：成功
EXPLAIN SELECT DISTINCT column1 FROM table_a WHERE column1 = COALESCE(NULLIF(column1, ''), 'default');
SELECT DISTINCT column1 FROM table_a WHERE column1 = COALESCE(NULLIF(column1, ''), 'default');

--step3：清理环境；expect：成功
DROP TABLE table_a;
--