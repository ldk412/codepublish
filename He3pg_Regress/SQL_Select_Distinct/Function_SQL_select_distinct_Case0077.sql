-- @testpoint: Regress, Function, SQL_select_distinct, 验证表table_a和table_b的多表JOIN查询计划和结果（验证多表JOIN条件下的DISTINCT查询）
-- @owner: zhouwen 
--step1：创建表table_a、table_b和table_c；expect：成功
DROP TABLE IF EXISTS table_a;
DROP TABLE IF EXISTS table_b;
DROP TABLE IF EXISTS table_c;
CREATE TABLE table_a (
    id SERIAL PRIMARY KEY,
    column1 TEXT,
    column2 TEXT,
    column3 TEXT,
    column4 TEXT,
    column5 TEXT
);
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

--step2：插入测试数据；expect：成功
INSERT INTO table_a (column1, column2, column3, column4, column5) VALUES
('A1', 'Value1', 'X1', 'Y1', 'Z1'),
('A1', 'Value2', 'X1', 'Y2', 'Z2'),
('A2', 'Value1', 'X2', 'Y1', 'Z1'),
('A2', 'Value2', 'X2', 'Y2', 'Z2');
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

--step3：执行EXPLAIN语句；expect：显示查询计划
EXPLAIN SELECT DISTINCT a.column1 FROM table_a a JOIN table_b b ON a.column1 = b.column1 JOIN table_c c ON b.id1 = c.id1;

--step4：执行SELECT语句；expect：返回DISTINCT的column1结果
SELECT DISTINCT a.column1 FROM table_a a JOIN table_b b ON a.column1 = b.column1 JOIN table_c c ON b.id1 = c.id1;

--step5：清理环境；expect：成功
DROP TABLE table_a;
DROP TABLE table_b;
DROP TABLE table_c;
--