-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例63: 测试分区表的附加和验证（哈希分区验证）
-- Step1: 创建哈希分区表
CREATE TABLE hash_parted (
	a int,
	b int
) PARTITION BY HASH (a int4_ops);
CREATE TABLE hpart_1 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 4, REMAINDER 0);
-- 预期结果：成功

-- Step2: 测试附加分区（验证扫描）
CREATE TABLE hpart_2 (LIKE hash_parted);
INSERT INTO hpart_2 VALUES (3, 0);
ALTER TABLE hash_parted ATTACH PARTITION hpart_2 FOR VALUES WITH (MODULUS 4, REMAINDER 1);
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE hash_parted, hpart_2;
-- 预期结果：成功



