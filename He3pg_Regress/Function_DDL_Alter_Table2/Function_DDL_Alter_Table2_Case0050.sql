-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例50: 测试添加列（IF NOT EXISTS）
-- Step1: 创建表
CREATE TABLE test_add_column(c1 integer);
-- 预期结果：成功

-- Step2: 添加列（成功）
ALTER TABLE test_add_column ADD COLUMN c2 integer;
-- 预期结果：成功

-- Step3: 添加已存在的列（失败）
ALTER TABLE test_add_column ADD COLUMN c2 integer; -- 列已存在，应失败
-- 预期结果：失败

-- Step4: 添加列（IF NOT EXISTS，跳过）
ALTER TABLE test_add_column ADD COLUMN IF NOT EXISTS c2 integer; -- 列已存在，跳过
-- 预期结果：成功（无操作）

-- Step5: 清理测试环境
DROP TABLE test_add_column;
-- 预期结果：成功



