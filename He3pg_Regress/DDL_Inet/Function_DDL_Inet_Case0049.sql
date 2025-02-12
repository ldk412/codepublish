-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功
SELECT '127.0.0.2'::inet  - ('127.0.0.2'::inet + 500);