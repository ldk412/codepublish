-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：失败（溢出错误）
SELECT '127.0.0.1'::inet - 10000000000;