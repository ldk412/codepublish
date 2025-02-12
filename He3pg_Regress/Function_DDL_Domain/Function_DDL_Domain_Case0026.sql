-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例26: 清理测试表和域（DEFAULT约束）。预期结果：成功
--Step1: 删除表
DROP TABLE domdeftest;

--Step2: 删除域
DROP DOMAIN ddef1 RESTRICT;



