-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例24: 清理测试表和域（NOT NULL约束）。预期结果：成功
--Step1: 删除表
DROP TABLE domnotnull;

--Step2: 删除域
DROP DOMAIN dnotnulltest CASCADE;




