-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功
SELECT i, c, i - c AS "minus" FROM inet_tbl;