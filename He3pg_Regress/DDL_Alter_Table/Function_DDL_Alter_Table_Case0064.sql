-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例64: 测试视图的删除。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT * FROM atacc1;

--Step3: 删除视图
DROP VIEW atacc1_view;

--Step4: 验证视图已删除
SELECT * FROM pg_views WHERE viewname = 'atacc1_view'; -- 应返回空结果



