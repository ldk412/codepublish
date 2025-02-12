-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例60: 测试分区表的附加和验证（循环继承）
-- Step1: 创建分区表
CREATE TABLE part_5 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试循环继承失败
ALTER TABLE part_5 ATTACH PARTITION list_parted2 FOR VALUES IN ('b');
ALTER TABLE list_parted2 ATTACH PARTITION list_parted2 FOR VALUES IN (0);
-- 预期结果：失败

-- Step3: 清理测试环境
DROP TABLE part_5, list_parted2;
-- 预期结果：成功



