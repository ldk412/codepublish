-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功
SELECT i, c, i | c AS "or" FROM inet_tbl;