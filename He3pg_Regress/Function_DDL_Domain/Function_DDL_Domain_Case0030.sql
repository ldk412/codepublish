-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例30: 清理测试表和域（NOT VALID约束）。预期结果：成功
--Step1: 删除表
DROP TABLE thethings;

--Step2: 删除域
DROP DOMAIN things CASCADE;




