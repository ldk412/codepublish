-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--6：测试网络地址
-- 预期：成功
SELECT '' AS ten, c AS cidr, network(c) AS "network(cidr)",
  i AS inet, network(i) AS "network(inet)" FROM INET_TBL;