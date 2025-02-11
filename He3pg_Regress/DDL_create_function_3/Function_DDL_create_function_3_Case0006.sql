-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 查询 pg_proc 条目，成功
SELECT proname, proisstrict FROM pg_proc
       WHERE oid in ('functest_F_1'::regproc,
                     'functest_F_2'::regproc,
                     'functest_F_3'::regproc,
                     'functest_F_4'::regproc) ORDER BY proname;
-- 预期结果：
--    proname    | proisstrict 
-- --------------+-------------
--  functest_f_1 | f
--  functest_f_2 | t
--  functest_f_3 | f
--  functest_f_4 | t
-- (4 rows)