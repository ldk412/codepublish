-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--4：测试支持函数
-- 预期：成功
SELECT '' AS ten, i AS inet, host(i), text(i), family(i) FROM INET_TBL;