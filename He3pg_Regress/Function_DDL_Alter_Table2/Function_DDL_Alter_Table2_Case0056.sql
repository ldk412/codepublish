-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例56: 测试分区表的附加和验证
-- Step1: 创建分区表
DROP TABLE IF EXISTS list_parted2;
CREATE TABLE list_parted2 (
	a int,
	b char
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试附加分区表
CREATE TABLE part_5 (
	LIKE list_parted2
) PARTITION BY LIST (b);
-- 预期结果：成功

-- Step3: 测试验证扫描失败
CREATE TABLE part_5_a PARTITION OF part_5 FOR VALUES IN ('a');
INSERT INTO part_5_a (a, b) VALUES (6, 'a');
ALTER TABLE list_parted2 ATTACH PARTITION part_5 FOR VALUES IN (5);
-- 预期结果：失败

-- Step4: 清理数据并重新附加
DELETE FROM part_5_a WHERE a NOT IN (3);
ALTER TABLE part_5 ADD CONSTRAINT check_a CHECK (a IS NOT NULL AND a = 5);
ALTER TABLE list_parted2 ATTACH PARTITION part_5 FOR VALUES IN (5);
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TABLE list_parted2, part_5, part_5_a;
-- 预期结果：成功


