-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例66: 清理测试表和域（CONSTRAINT约束）。预期结果：成功
--Step1: 删除表
DROP TABLE domcontest;

--Step2: 删除域
DROP DOMAIN con CASCADE;




