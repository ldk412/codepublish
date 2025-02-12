-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例67: 测试分区表的分离操作
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 创建分区并分离
CREATE TABLE part_1 (LIKE list_parted2);
ALTER TABLE list_parted2 ATTACH PARTITION part_1 FOR VALUES IN (1);
ALTER TABLE list_parted2 DETACH PARTITION part_1;
-- 预期结果：成功

-- Step3: 测试分离后的分区属性
SELECT attinhcount, attislocal FROM pg_attribute WHERE attrelid = 'part_1'::regclass AND attnum > 0;
SELECT coninhcount, conislocal FROM pg_constraint WHERE conrelid = 'part_1'::regclass AND conname = 'check_a';
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE list_parted2, part_1;
-- 预期结果：成功



