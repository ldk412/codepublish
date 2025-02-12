-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 使用 pg_get_functiondef 查询函数定义，成功
SELECT pg_get_functiondef('functest_A_1'::regproc);
-- 预期结果：
--                         pg_get_functiondef                         
-- --------------------------------------------------------------------
--  CREATE OR REPLACE FUNCTION temp_func_test.functest_a_1(text, date)+
--   RETURNS boolean                                                  +
--   LANGUAGE sql                                                     +
--  AS $function$SELECT $1 = 'abcd' AND $2 > '2001-01-01'$function$   +
-- 
-- (1 row)

SELECT pg_get_functiondef('functest_B_3'::regproc);
-- 预期结果：
--                       pg_get_functiondef                        
-- -----------------------------------------------------------------
--  CREATE OR REPLACE FUNCTION temp_func_test.functest_b_3(integer)+
--   RETURNS boolean                                               +
--   LANGUAGE sql                                                  +
--   STABLE                                                        +
--  AS $function$SELECT $1 = 0$function$                           +
-- 
-- (1 row)

SELECT pg_get_functiondef('functest_C_3'::regproc);
-- 预期结果：
--                       pg_get_functiondef                        
-- -----------------------------------------------------------------
--  CREATE OR REPLACE FUNCTION temp_func_test.functest_c_3(integer)+
--   RETURNS boolean                                               +
--   LANGUAGE sql                                                  +
--   SECURITY DEFINER                                              +
--  AS $function$SELECT $1 < 0$function$                           +
-- 
-- (1 row)

SELECT pg_get_functiondef('functest_F_2'::regproc);
-- 预期结果：
--                       pg_get_functiondef                        
-- -----------------------------------------------------------------
--  CREATE OR REPLACE FUNCTION temp_func_test.functest_f_2(integer)+
--   RETURNS boolean                                               +
--   LANGUAGE sql                                                  +
--   STRICT                                                        +
--  AS $function$SELECT $1 = 50$function$                          +
-- 
-- (1 row)