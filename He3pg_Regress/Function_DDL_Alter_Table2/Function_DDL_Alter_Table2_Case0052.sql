-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例52: 测试分区表的附加操作
-- Step1: 创建分区表
CREATE TABLE list_parted (
	a int NOT NULL,
	b char(2) COLLATE "C",
	CONSTRAINT check_a CHECK (a > 0)
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试附加分区
CREATE TABLE part_1 (
	a int NOT NULL,
	b char(2) COLLATE "C",
	CONSTRAINT check_a CHECK (a > 0)
);
ALTER TABLE list_parted ATTACH PARTITION part_1 FOR VALUES IN (1);
-- 预期结果：成功

-- Step3: 测试附加分区失败（重复值）
CREATE TABLE fail_part (LIKE part_1 INCLUDING CONSTRAINTS);
ALTER TABLE list_parted ATTACH PARTITION fail_part FOR VALUES IN (1); -- 重复值，应失败
-- 预期结果：失败

-- Step4: 测试附加默认分区
CREATE TABLE def_part (LIKE part_1 INCLUDING CONSTRAINTS);
ALTER TABLE list_parted ATTACH PARTITION def_part DEFAULT;
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TABLE list_parted, def_part, part_1;
-- 预期结果：成功



