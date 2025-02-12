-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例81: 测试分区表的附加和验证（默认分区）
-- Step1: 创建分区表
CREATE TABLE defpart_attach_test (a int) PARTITION BY LIST (a);
CREATE TABLE defpart_attach_test1 PARTITION OF defpart_attach_test FOR VALUES IN (1);
-- 预期结果：成功

-- Step2: 测试附加分区
CREATE TABLE defpart_attach_test_2 (LIKE defpart_attach_test);
ALTER TABLE defpart_attach_test ATTACH PARTITION defpart_attach_test_2 FOR VALUES IN (2);
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE defpart_attach_test, defpart_attach_test_2;
-- 预期结果：成功



