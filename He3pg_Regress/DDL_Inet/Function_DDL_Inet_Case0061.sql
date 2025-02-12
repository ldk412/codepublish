-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功（相同地址族）
SELECT inet_merge(c, i) FROM INET_TBL WHERE inet_same_family(c, i);