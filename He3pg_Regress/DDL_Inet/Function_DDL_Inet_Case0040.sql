-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
-- 预期：成功
SELECT i, c, i & c AS "and" FROM inet_tbl;