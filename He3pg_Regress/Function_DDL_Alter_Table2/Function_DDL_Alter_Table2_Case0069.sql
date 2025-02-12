-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例69: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试仅对父表添加/删除列失败
ALTER TABLE ONLY list_parted2 ADD COLUMN c int;
ALTER TABLE ONLY list_parted2 DROP COLUMN b;
-- 预期结果：失败

-- Step3: 测试对分区表添加/删除列失败
CREATE TABLE part_2 (LIKE list_parted2);
ALTER TABLE part_2 ADD COLUMN c text;
ALTER TABLE part_2 DROP COLUMN b;
-- 预期结果：失败

-- Step4: 清理测试环境
DROP TABLE list_parted2, part_2;
-- 预期结果：成功



