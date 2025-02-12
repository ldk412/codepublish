-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例39: 测试复合类型的修改
-- Step1: 创建复合类型
CREATE TYPE test_type AS (a int, b text);
-- 预期结果：成功

-- Step2: 修改复合类型
ALTER TYPE test_type ADD ATTRIBUTE c text;
ALTER TYPE test_type ALTER ATTRIBUTE b SET DATA TYPE varchar;
-- 预期结果：成功

-- Step3: 删除复合类型属性
ALTER TYPE test_type DROP ATTRIBUTE b;
ALTER TYPE test_type DROP ATTRIBUTE IF EXISTS d;
-- 预期结果：成功

-- Step4: 重命名复合类型属性
ALTER TYPE test_type RENAME ATTRIBUTE a TO aa;
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TYPE test_type;
-- 预期结果：成功



