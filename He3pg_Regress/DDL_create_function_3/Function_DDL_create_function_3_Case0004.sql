-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建函数 functest_C_1，成功
CREATE FUNCTION functest_C_1(int) RETURNS bool LANGUAGE 'sql'
       AS 'SELECT $1 > 0';

-- 创建函数 functest_C_2，成功
CREATE FUNCTION functest_C_2(int) RETURNS bool LANGUAGE 'sql'
       SECURITY DEFINER AS 'SELECT $1 = 0';

-- 创建函数 functest_C_3，成功
CREATE FUNCTION functest_C_3(int) RETURNS bool LANGUAGE 'sql'
       SECURITY INVOKER AS 'SELECT $1 < 0';

-- 查询 pg_proc 条目，成功
SELECT proname, prosecdef FROM pg_proc
       WHERE oid in ('functest_C_1'::regproc,
                     'functest_C_2'::regproc,
                     'functest_C_3'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | prosecdef 
-- --------------+-----------
--  functest_c_1 | f
--  functest_c_2 | t
--  functest_c_3 | f
-- (3 rows)

-- 修改函数 functest_C_1 的属性，成功（不影响 security definer 属性）
ALTER FUNCTION functest_C_1(int) IMMUTABLE;

-- 修改函数 functest_C_2 的属性，成功
ALTER FUNCTION functest_C_2(int) SECURITY INVOKER;

-- 修改函数 functest_C_3 的属性，成功
ALTER FUNCTION functest_C_3(int) SECURITY DEFINER;

-- 查询 pg_proc 条目，成功
SELECT proname, prosecdef FROM pg_proc
       WHERE oid in ('functest_C_1'::regproc,
                     'functest_C_2'::regproc,
                     'functest_C_3'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | prosecdef 
-- --------------+-----------
--  functest_c_1 | f
--  functest_c_2 | f
--  functest_c_3 | t
-- (3 rows)