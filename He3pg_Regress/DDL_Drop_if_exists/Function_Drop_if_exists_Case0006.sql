-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP TYPE的IF EXISTS选项
-- 尝试删除不存在的类型，失败
DROP TYPE test_type_exists;  --fail

-- 尝试删除不存在的类型，成功
DROP TYPE IF EXISTS test_type_exists;

-- 创建类型，成功
CREATE TYPE test_type_exists AS (a int, b text);

-- 删除类型，成功
DROP TYPE IF EXISTS test_type_exists;

-- 再次删除类型，失败
DROP TYPE test_type_exists;  --fail