-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：失败（不同地址族）
SELECT inet_merge(c, i) FROM INET_TBL;