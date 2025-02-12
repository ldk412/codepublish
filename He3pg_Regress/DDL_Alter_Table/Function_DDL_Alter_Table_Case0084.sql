-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例84: 测试ALTER TABLE修改列排序规则（使用COLLATE子句）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test text COLLATE "C");

--Step2: 修改列排序规则（使用COLLATE子句）
ALTER TABLE atacc1 ALTER COLUMN test SET DEFAULT 'abc' COLLATE "POSIX";

--Step3: 插入数据
INSERT INTO atacc1 VALUES ('abc');

--Step4: 查询数据
SELECT * FROM atacc1; -- 应返回 test = 'abc'


