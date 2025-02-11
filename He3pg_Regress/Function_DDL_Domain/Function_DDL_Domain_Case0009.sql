-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例9: 清理测试表和域（数组类型）。预期结果：成功
--Step1: 删除表
DROP TABLE domarrtest;

--Step2: 删除域
DROP DOMAIN domainint4arr RESTRICT;
DROP DOMAIN domainchar4arr RESTRICT;




