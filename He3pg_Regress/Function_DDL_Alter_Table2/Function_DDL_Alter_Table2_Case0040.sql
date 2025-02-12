-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例40: 测试复合类型与表的关联
-- Step1: 创建复合类型和表
CREATE TYPE test_type1 AS (a int, b text);
CREATE TABLE test_tbl1 (x int, y test_type1);
-- 预期结果：成功

-- Step2: 修改复合类型并级联更新表
ALTER TYPE test_type1 ADD ATTRIBUTE c text CASCADE;
-- 预期结果：成功

-- Step3: 修改复合类型属性并级联更新表
ALTER TYPE test_type1 ALTER ATTRIBUTE b TYPE varchar CASCADE;
-- 预期结果：失败

-- Step4: 清理测试环境
DROP TABLE test_tbl1;
DROP TYPE test_type1;
-- 预期结果：成功



