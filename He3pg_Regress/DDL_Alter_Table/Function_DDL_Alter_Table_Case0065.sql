-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例65: 测试视图的重命名。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 创建视图
CREATE VIEW atacc1_view AS SELECT * FROM atacc1;

--Step3: 重命名视图
ALTER VIEW atacc1_view RENAME TO atacc1_view_new;

--Step4: 验证重命名
SELECT * FROM atacc1_view_new; -- 应返回空结果



