-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例64: 测试分区表的附加和验证（哈希分区验证）
-- Step1: 创建哈希分区表
CREATE TABLE hash_parted (
	a int,
	b int
) PARTITION BY HASH (a int4_ops);
CREATE TABLE hpart_1 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 4, REMAINDER 0);
-- 预期结果：成功

-- Step2: 测试附加分区表（验证扫描）
CREATE TABLE hpart_5 (
	LIKE hash_parted
) PARTITION BY LIST (b);
CREATE TABLE hpart_5_a PARTITION OF hpart_5 FOR VALUES IN ('1', '2', '3');
INSERT INTO hpart_5_a (a, b) VALUES (7, 1);
ALTER TABLE hash_parted ATTACH PARTITION hpart_5 FOR VALUES WITH (MODULUS 4, REMAINDER 2);
-- 预期结果：失败

-- Step3: 删除冲突数据并重新附加分区
DELETE FROM hpart_5_a WHERE a=7;
ALTER TABLE hash_parted ATTACH PARTITION hpart_5 FOR VALUES WITH (MODULUS 4, REMAINDER 2);
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE hash_parted, hpart_5, hpart_5_a;
-- 预期结果：成功



