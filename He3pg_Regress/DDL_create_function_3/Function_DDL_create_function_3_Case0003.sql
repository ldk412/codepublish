-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建函数 functest_B_1，成功
CREATE FUNCTION functest_B_1(int) RETURNS bool LANGUAGE 'sql'
       AS 'SELECT $1 > 0';

-- 创建函数 functest_B_2，成功
CREATE FUNCTION functest_B_2(int) RETURNS bool LANGUAGE 'sql'
       IMMUTABLE AS 'SELECT $1 > 0';

-- 创建函数 functest_B_3，成功
CREATE FUNCTION functest_B_3(int) RETURNS bool LANGUAGE 'sql'
       STABLE AS 'SELECT $1 = 0';

-- 创建函数 functest_B_4，成功
CREATE FUNCTION functest_B_4(int) RETURNS bool LANGUAGE 'sql'
       VOLATILE AS 'SELECT $1 < 0';

-- 查询 pg_proc 条目，成功
SELECT proname, provolatile FROM pg_proc
       WHERE oid in ('functest_B_1'::regproc,
                     'functest_B_2'::regproc,
                     'functest_B_3'::regproc,
                     'functest_B_4'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | provolatile 
-- --------------+-------------
--  functest_b_1 | v
--  functest_b_2 | i
--  functest_b_3 | s
--  functest_b_4 | v
-- (4 rows)

-- 修改函数 functest_B_2 的属性，成功
ALTER FUNCTION functest_B_2(int) VOLATILE;

-- 修改函数 functest_B_3 的成本，成功（不影响 volatile 属性）
ALTER FUNCTION functest_B_3(int) COST 100;

-- 查询 pg_proc 条目，成功
SELECT proname, provolatile FROM pg_proc
       WHERE oid in ('functest_B_1'::regproc,
                     'functest_B_2'::regproc,
                     'functest_B_3'::regproc,
                     'functest_B_4'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | provolatile 
-- --------------+-------------
--  functest_b_1 | v
--  functest_b_2 | v
--  functest_b_3 | s
--  functest_b_4 | v
-- (4 rows)