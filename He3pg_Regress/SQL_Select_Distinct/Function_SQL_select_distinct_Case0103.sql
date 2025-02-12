-- @testpoint: Regress, Function, SQL_select_distinct, 验证表table_a的子查询DISTINCT查询计划和结果（验证子查询条件下的DISTINCT查询）
-- @owner: zhouwen 
--step1：创建表table_a；expect：成功
DROP TABLE IF EXISTS table_a;
CREATE TABLE table_a (
    id SERIAL PRIMARY KEY,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    column4 TEXT,
    column5 TEXT
);

--step2：插入测试数据；expect：成功
INSERT INTO table_a (column1, column2, column3, column4, column5) VALUES
('A1', 'Value1', 'X1', 'Y1', 'Z1'),
('A1', 'Value2', 'X1', 'Y2', 'Z2'),
('A2', 'Value1', 'X2', 'Y1', 'Z1'),
('A2', 'Value2', 'X2', 'Y2', 'Z2');

--step3：执行EXPLAIN语句；expect：显示查询计划
EXPLAIN SELECT DISTINCT column1 FROM (SELECT DISTINCT column1 FROM table_a WHERE column1 IS NOT NULL) AS subquery;

--step4：执行SELECT语句；expect：返回子查询后的DISTINCT column1结果
SELECT DISTINCT column1 FROM (SELECT DISTINCT column1 FROM table_a WHERE column1 IS NOT NULL) AS subquery;

--step5：清理环境；expect：成功
DROP TABLE table_a;
--