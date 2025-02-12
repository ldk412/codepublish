-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例18: 清理测试表和域（数组）。预期结果：成功
--Step1: 删除表
DROP TABLE pitable;

--Step2: 删除域
DROP DOMAIN posint CASCADE;



