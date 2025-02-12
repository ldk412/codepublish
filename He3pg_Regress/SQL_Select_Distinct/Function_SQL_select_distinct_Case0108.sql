-- @testpoint: Regress, Function, SQL_select_distinct, 验证表table_a的INSERT INTO SELECT DISTINCT操作（验证INSERT INTO SELECT DISTINCT的功能）
-- @owner: zhouwen 
--step1：创建表table_a和table_b；expect：成功
DROP TABLE IF EXISTS table_a;
DROP TABLE IF EXISTS table_b;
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

--step3：执行INSERT INTO SELECT DISTINCT操作；expect：成功
INSERT INTO table_a (column1, column2) SELECT DISTINCT column1, column2 FROM table_b;

--step4：验证插入结果；expect：成功
SELECT * FROM table_a;

--step5：清理环境；expect：成功
DROP TABLE table_a;
DROP TABLE table_b;
--