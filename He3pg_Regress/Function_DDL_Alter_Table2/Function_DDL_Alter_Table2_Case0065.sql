-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例65: 测试分区表的附加和验证（哈希分区验证）
-- Step1: 创建哈希分区表
CREATE TABLE hash_parted (
	a int,
	b int
) PARTITION BY HASH (a int4_ops);
CREATE TABLE hpart_1 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 4, REMAINDER 0);
-- 预期结果：成功

-- Step2: 测试附加分区失败（无效的MODULUS和REMAINDER）
CREATE TABLE fail_part (LIKE hash_parted);
ALTER TABLE hash_parted ATTACH PARTITION fail_part FOR VALUES WITH (MODULUS 0, REMAINDER 1);
ALTER TABLE hash_parted ATTACH PARTITION fail_part FOR VALUES WITH (MODULUS 8, REMAINDER 8);
ALTER TABLE hash_parted ATTACH PARTITION fail_part FOR VALUES WITH (MODULUS 3, REMAINDER 2);
-- 预期结果：失败

-- Step3: 清理测试环境
DROP TABLE hash_parted, fail_part;
-- 预期结果：成功



