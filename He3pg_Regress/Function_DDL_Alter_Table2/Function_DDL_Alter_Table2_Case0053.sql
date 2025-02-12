-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例53: 测试分区表的验证扫描
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b char
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试验证扫描失败
CREATE TABLE part_2 (LIKE list_parted2);
INSERT INTO part_2 VALUES (3, 'a');
ALTER TABLE list_parted2 ATTACH PARTITION part_2 FOR VALUES IN (2); -- 验证失败，应报错
-- 预期结果：失败

-- Step3: 清理数据并重新附加
DELETE FROM part_2 WHERE part_2.a=3;
ALTER TABLE list_parted2 ATTACH PARTITION part_2 FOR VALUES IN (2);
-- 预期结果：成功

-- Step4: 测试默认分区扫描
CREATE TABLE list_parted2_def PARTITION OF list_parted2 DEFAULT;
INSERT INTO list_parted2_def VALUES (11, 'z');
CREATE TABLE part_3 (LIKE list_parted2);
ALTER TABLE list_parted2 ATTACH PARTITION part_3 FOR VALUES IN (11); -- 验证失败，应报错
-- 预期结果：失败

-- Step5: 清理数据并重新附加
DELETE FROM list_parted2_def WHERE a = 11;
ALTER TABLE list_parted2 ATTACH PARTITION part_3 FOR VALUES IN (11);
-- 预期结果：成功



