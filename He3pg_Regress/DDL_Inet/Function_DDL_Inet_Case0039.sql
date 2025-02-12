-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--16：测试 INET 布尔和算术运算符
-- 预期：成功
SELECT i, ~i AS "~i" FROM inet_tbl;