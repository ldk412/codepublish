-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 

-- 删除不存在的函数，失败
DROP FUNCTION test_function_exists();  --fail

-- 删除不存在的函数，成功
DROP FUNCTION IF EXISTS test_function_exists();

-- 删除不存在的函数，失败
DROP FUNCTION test_function_exists(int, text, int[]);  --fail

-- 删除不存在的函数，成功
DROP FUNCTION IF EXISTS test_function_exists(int, text, int[]);

-- 删除不存在的聚合函数，成功
DROP AGGREGATE IF EXISTS test_aggregate_exists(*);

-- 删除不存在的聚合函数，成功
DROP AGGREGATE IF EXISTS test_aggregate_exists(int);
