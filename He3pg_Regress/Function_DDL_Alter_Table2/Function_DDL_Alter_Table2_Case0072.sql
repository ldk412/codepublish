-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例72: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试删除继承的NOT NULL或检查约束失败
ALTER TABLE list_parted2 ALTER b SET NOT NULL, ADD CONSTRAINT check_a2 CHECK (a > 0);
CREATE TABLE part_2 (LIKE list_parted2);
ALTER TABLE part_2 ALTER b DROP NOT NULL;
ALTER TABLE part_2 DROP CONSTRAINT check_a2;
-- 预期结果：失败

-- Step3: 清理测试环境
DROP TABLE list_parted2, part_2;
-- 预期结果：成功



