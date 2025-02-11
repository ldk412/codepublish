-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功
SELECT '127::1'::inet - '127::2'::inet;