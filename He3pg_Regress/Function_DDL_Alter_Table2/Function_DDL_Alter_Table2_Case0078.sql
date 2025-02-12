-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例78: 测试分区表的验证约束
-- Step1: 创建分区表
CREATE TABLE parted_validate_test (a int) PARTITION BY LIST (a);
CREATE TABLE parted_validate_test_1 PARTITION OF parted_validate_test FOR VALUES IN (0, 1);
-- 预期结果：成功

-- Step2: 测试验证约束
ALTER TABLE parted_validate_test ADD CONSTRAINT parted_validate_test_chka CHECK (a > 0) NOT VALID;
ALTER TABLE parted_validate_test VALIDATE CONSTRAINT parted_validate_test_chka;
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE parted_validate_test;
-- 预期结果：成功



