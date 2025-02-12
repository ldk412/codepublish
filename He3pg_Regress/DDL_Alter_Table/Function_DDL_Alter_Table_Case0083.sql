-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例83: 测试ALTER TABLE修改列排序规则（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test text COLLATE "C");

--Step2: 尝试修改列排序规则（应失败）
ALTER TABLE atacc1 ALTER COLUMN test SET DEFAULT 'abc' COLLATE "invalid_collation"; -- 应失败，排序规则无效



