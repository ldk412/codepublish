-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例6: 清理测试表和域。预期结果：成功
--Step1: 删除表
DROP TABLE basictest;

--Step2: 删除域
DROP DOMAIN domainvarchar RESTRICT;
DROP DOMAIN domainnumeric RESTRICT;
DROP DOMAIN domainint4 RESTRICT;
DROP DOMAIN domaintext RESTRICT;



