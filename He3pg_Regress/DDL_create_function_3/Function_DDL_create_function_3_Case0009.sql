-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建重载函数，成功
CREATE FUNCTION functest_B_2(bigint) RETURNS bool LANGUAGE 'sql'
       IMMUTABLE AS 'SELECT $1 > 0';

-- 删除不存在的函数，预期失败
DROP FUNCTION functest_b_1;
-- 预期错误：ERROR: could not find a function named "functest_b_1"

-- 删除重载函数，预期失败（函数名不唯一）
DROP FUNCTION functest_b_2;
-- 预期错误：ERROR: function name "functest_b_2" is not unique
-- 预期提示：HINT: Specify the argument list to select the function unambiguously.