-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例22: 清理测试表和域（默认值）。预期结果：成功
--Step1: 删除表
DROP TABLE defaulttest CASCADE;

--Step2: 删除域
DROP DOMAIN ddef1 RESTRICT;
DROP DOMAIN ddef2 RESTRICT;
DROP DOMAIN ddef3 RESTRICT;
DROP DOMAIN ddef4 RESTRICT;
DROP DOMAIN ddef5 RESTRICT;

--Step3: 删除序列
DROP SEQUENCE ddef4_seq;



