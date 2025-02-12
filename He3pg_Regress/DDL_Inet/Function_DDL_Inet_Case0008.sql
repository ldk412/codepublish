-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--5：测试广播地址
-- 预期：成功
SELECT '' AS ten, c AS cidr, broadcast(c),
  i AS inet, broadcast(i) FROM INET_TBL;