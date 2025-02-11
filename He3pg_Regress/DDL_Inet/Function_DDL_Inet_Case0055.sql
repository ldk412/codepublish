-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：失败（溢出错误）
SELECT '126::1'::inet - '127::2'::inet;