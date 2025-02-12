-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例70: 测试视图的插入限制。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT test FROM atacc1;

--Step3: 尝试插入数据到视图（应失败）
INSERT INTO atacc1_view VALUES (5); -- 应失败，因为视图不包含所有列



