-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP SCHEMA的IF EXISTS选项
-- 尝试删除不存在的模式，失败
DROP SCHEMA test_schema_exists;  --fail

-- 尝试删除不存在的模式，成功（
DROP SCHEMA IF EXISTS test_schema_exists;

-- 创建模式，成功
CREATE SCHEMA test_schema_exists;

-- 删除模式，成功
DROP SCHEMA IF EXISTS test_schema_exists;

-- 再次删除模式，失败
DROP SCHEMA test_schema_exists; --fail