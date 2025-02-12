-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例59: 测试分区表的附加和验证（已存在分区）
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试附加已存在的分区失败
CREATE TABLE part_2 (LIKE list_parted2);
ALTER TABLE list_parted2 ATTACH PARTITION part_2 FOR VALUES IN (2);
-- 预期结果：失败

-- Step3: 清理测试环境
DROP TABLE list_parted2, part_2;
-- 预期结果：成功



