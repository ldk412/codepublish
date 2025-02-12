-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例74: 测试分区表的继承
-- Step1: 创建分区表
CREATE TABLE part_2 (
	a int,
	b text
);
-- 预期结果：成功

-- Step2: 测试分区表参与常规继承失败
CREATE TABLE inh_test () INHERITS (part_2);
CREATE TABLE inh_test (LIKE part_2);

-- 预期结果：失败

-- Step3: 清理测试环境
DROP TABLE part_2, inh_test;
-- 预期结果：成功



