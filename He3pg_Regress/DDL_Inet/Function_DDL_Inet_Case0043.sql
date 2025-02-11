-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功
SELECT i, i - 500 AS "i-500" FROM inet_tbl;