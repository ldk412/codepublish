-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例61: 测试创建视图并修改。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入数据
INSERT INTO atacc1 VALUES (1), (2), (3);

--Step3: 创建视图
CREATE VIEW atacc1_view AS SELECT * FROM atacc1;

--Step4: 修改视图
CREATE OR REPLACE VIEW atacc1_view AS SELECT test FROM atacc1 WHERE test > 1;

--Step5: 查询视图数据
SELECT * FROM atacc1_view; -- 应返回 2, 3



