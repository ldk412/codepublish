-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例66: 测试分区表的分离操作
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试分离分区失败（表未分区）
CREATE TABLE regular_table (a int);
ALTER TABLE regular_table DETACH PARTITION any_name;
-- 预期结果：失败

-- Step3: 测试分离分区失败（分区不存在）
ALTER TABLE list_parted2 DETACH PARTITION part_4;
-- 预期结果：失败

-- Step4: 测试分离分区失败（分区不属于父表）
CREATE TABLE not_a_part (a int);
ALTER TABLE list_parted2 DETACH PARTITION not_a_part;
-- 预期结果：失败

-- Step5: 清理测试环境
DROP TABLE list_parted2, regular_table, not_a_part;
-- 预期结果：成功



