-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例76: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE list_parted (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试删除非分区键列成功
ALTER TABLE list_parted DROP COLUMN b;
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE list_parted;
-- 预期结果：成功



