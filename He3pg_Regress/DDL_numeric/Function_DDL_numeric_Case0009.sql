-- @testpoint: Regress, Function, DDL_numeric
-- @owner:jiamin

-- 创建表，成功
DROP TABLE IF EXISTS num_data;
CREATE TABLE num_data (id int4, val numeric(210,10));
-- 插入数据，成功
BEGIN TRANSACTION;
INSERT INTO num_data VALUES (0, '0');
INSERT INTO num_data VALUES (1, '0');
INSERT INTO num_data VALUES (2, '-34338492.215397047');
INSERT INTO num_data VALUES (3, '4.31');
INSERT INTO num_data VALUES (4, '7799461.4119');
INSERT INTO num_data VALUES (5, '16397.038491');
INSERT INTO num_data VALUES (6, '93901.57763026');
INSERT INTO num_data VALUES (7, '-83028485');
INSERT INTO num_data VALUES (8, '74881');
INSERT INTO num_data VALUES (9, '-24926804.045047420');
COMMIT TRANSACTION;
-- 清理环境；成功
DROP TABLE num_data;