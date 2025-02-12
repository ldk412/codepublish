-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建函数 functest_A_1，成功
CREATE FUNCTION functest_A_1(text, date) RETURNS bool LANGUAGE 'sql'
       AS 'SELECT $1 = ''abcd'' AND $2 > ''2001-01-01''';

-- 创建函数 functest_A_2，成功
CREATE FUNCTION functest_A_2(text[]) RETURNS int LANGUAGE 'sql'
       AS 'SELECT $1[0]::int';

-- 创建函数 functest_A_3，成功
CREATE FUNCTION functest_A_3() RETURNS bool LANGUAGE 'sql'
       AS 'SELECT false';

-- 查询 pg_proc 条目，成功
SELECT proname, prorettype::regtype, proargtypes::regtype[] FROM pg_proc
       WHERE oid in ('functest_A_1'::regproc,
                     'functest_A_2'::regproc,
                     'functest_A_3'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | prorettype |    proargtypes    
-- --------------+------------+-------------------
--  functest_a_1 | boolean    | [0:1]={text,date}
--  functest_a_2 | integer    | [0:0]={text[]}
--  functest_a_3 | boolean    | {}
-- (3 rows)