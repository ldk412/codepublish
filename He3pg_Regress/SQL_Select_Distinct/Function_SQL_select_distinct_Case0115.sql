-- @testpoint: Regress, Function, SQL_select_distinct, 验证表table_a的动态查询准备和执行（验证PREPARE和EXECUTE的DISTINCT查询）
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

--step3：准备动态查询；expect：成功
PREPARE stmt AS SELECT DISTINCT column1 FROM table_a WHERE column2 = $1;

--step4：执行动态查询；expect：返回满足条件的DISTINCT column1结果
EXPLAIN EXECUTE stmt('Value1');
EXECUTE stmt('Value1');

--step5：清理环境；expect：成功
DEALLOCATE stmt;
DROP TABLE table_a;
--