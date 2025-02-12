-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建带有默认参数的函数，成功
CREATE FUNCTION functest_IS_1(a int, b int default 1, c text default 'foo')
    RETURNS int
    LANGUAGE SQL
    AS 'SELECT $1 + $2';

-- 创建带有 OUT 参数的函数，成功
CREATE FUNCTION functest_IS_2(out a int, b int default 1)
    RETURNS int
    LANGUAGE SQL
    AS 'SELECT $1';

-- 创建带有默认值和 OUT 参数的函数，成功
CREATE FUNCTION functest_IS_3(a int default 1, out b int)
    RETURNS int
    LANGUAGE SQL
    AS 'SELECT $1';

-- 查询 information_schema 中的函数参数信息，成功
SELECT routine_name, ordinal_position, parameter_name, parameter_default
    FROM information_schema.parameters JOIN information_schema.routines USING (specific_schema, specific_name)
    WHERE routine_schema = 'temp_func_test' AND routine_name ~ '^functest_is_'
    ORDER BY 1, 2;
-- 预期结果：
--  routine_name  | ordinal_position | parameter_name | parameter_default 
-- ---------------+------------------+----------------+-------------------
--  functest_is_1 |                1 | a              | 
--  functest_is_1 |                2 | b              | 1
--  functest_is_1 |                3 | c              | 'foo'::text
--  functest_is_2 |                1 | a              | 
--  functest_is_2 |                2 | b              | 1
--  functest_is_3 |                1 | a              | 1
--  functest_is_3 |                2 | b              | 
-- (7 rows)

-- 删除测试函数，成功
DROP FUNCTION functest_IS_1(int, int, text), functest_IS_2(int), functest_IS_3(int);