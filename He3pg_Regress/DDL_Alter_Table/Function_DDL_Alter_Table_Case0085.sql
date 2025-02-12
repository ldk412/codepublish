-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例85: 测试ALTER TABLE修改列排序规则（失败案例，数据不兼容）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test text COLLATE "C");

--Step2: 插入数据
INSERT INTO atacc1 VALUES ('abc');

--Step3: 尝试修改列排序规则
ALTER TABLE atacc1 ALTER COLUMN test SET DEFAULT 'abc' COLLATE "POSIX";



