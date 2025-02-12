-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：失败（溢出错误）
SELECT '127::1'::inet - '126::2'::inet;