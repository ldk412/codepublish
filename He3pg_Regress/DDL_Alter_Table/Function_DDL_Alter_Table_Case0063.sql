-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例63: 测试视图的更新。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入数据
INSERT INTO atacc1 VALUES (1), (2), (3);

--Step3: 创建视图
CREATE VIEW atacc1_view AS SELECT * FROM atacc1;

--Step4: 更新视图
UPDATE atacc1_view SET test = 4 WHERE test = 2;

--Step5: 查询表数据
SELECT * FROM atacc1; -- 应返回 1, 4, 3



