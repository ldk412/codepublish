-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建函数 functest_E_1，成功
CREATE FUNCTION functest_E_1(int) RETURNS bool LANGUAGE 'sql'
       AS 'SELECT $1 > 100';

-- 创建函数 functest_E_2，成功
CREATE FUNCTION functest_E_2(int) RETURNS bool LANGUAGE 'sql'
       LEAKPROOF AS 'SELECT $1 > 100';

-- 查询 pg_proc 条目，成功
SELECT proname, proleakproof FROM pg_proc
       WHERE oid in ('functest_E_1'::regproc,
                     'functest_E_2'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | proleakproof 
-- --------------+--------------
--  functest_e_1 | f
--  functest_e_2 | t
-- (2 rows)

-- 修改函数 functest_E_1 的属性，成功
ALTER FUNCTION functest_E_1(int) LEAKPROOF;

-- 修改函数 functest_E_2 的属性，成功（不影响 leakproof 属性）
ALTER FUNCTION functest_E_2(int) STABLE;

-- 查询 pg_proc 条目，成功
SELECT proname, proleakproof FROM pg_proc
       WHERE oid in ('functest_E_1'::regproc,
                     'functest_E_2'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | proleakproof 
-- --------------+--------------
--  functest_e_1 | t
--  functest_e_2 | t
-- (2 rows)

-- 修改函数 functest_E_2 的属性，成功
ALTER FUNCTION functest_E_2(int) NOT LEAKPROOF;

-- 查询 pg_proc 条目，成功
SELECT proname, proleakproof FROM pg_proc
       WHERE oid in ('functest_E_1'::regproc,
                     'functest_E_2'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | proleakproof 
-- --------------+--------------
--  functest_e_1 | t
--  functest_e_2 | f
-- (2 rows)

-- 测试非超级用户修改 leakproof 属性，预期失败
ALTER FUNCTION functest_E_1(int) OWNER TO regress_unpriv_user;
ALTER FUNCTION functest_E_2(int) OWNER TO regress_unpriv_user;

-- 切换到非超级用户，预期失败
SET SESSION AUTHORIZATION regress_unpriv_user;
SET search_path TO temp_func_test, public;

-- 修改函数 functest_E_1 的属性，预期失败
ALTER FUNCTION functest_E_1(int) NOT LEAKPROOF;
-- 预期错误：ERROR: only superuser can define a leakproof function

-- 创建函数 functest_E_3，预期失败
CREATE FUNCTION functest_E_3(int) RETURNS bool LANGUAGE 'sql'
       LEAKPROOF AS 'SELECT $1 < 200';
-- 预期错误：ERROR: only superuser can define a leakproof function

-- 切换回超级用户
RESET SESSION AUTHORIZATION;