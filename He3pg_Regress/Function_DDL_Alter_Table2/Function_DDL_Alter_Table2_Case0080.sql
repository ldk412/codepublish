-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例80: 测试分区表的附加和验证（默认分区）
-- Step1: 创建分区表
CREATE TABLE defpart_attach_test (a int) PARTITION BY LIST (a);
CREATE TABLE defpart_attach_test1 PARTITION OF defpart_attach_test FOR VALUES IN (1);
-- 预期结果：成功

-- Step2: 测试附加默认分区失败（违反约束）
CREATE TABLE defpart_attach_test_d (b int, a int);
ALTER TABLE defpart_attach_test_d DROP b;
INSERT INTO defpart_attach_test_d VALUES (1), (2);
ALTER TABLE defpart_attach_test ATTACH PARTITION defpart_attach_test_d DEFAULT;
-- 预期结果：失败

-- Step3: 删除冲突数据并重新附加默认分区
DELETE FROM defpart_attach_test_d WHERE a = 1;
ALTER TABLE defpart_attach_test_d ADD CHECK (a > 1);
ALTER TABLE defpart_attach_test ATTACH PARTITION defpart_attach_test_d DEFAULT;
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE defpart_attach_test, defpart_attach_test_d;
-- 预期结果：成功



