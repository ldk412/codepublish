-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--8：测试掩码长度小于8的记录
-- 预期：成功
SELECT '' AS four, c AS cidr, masklen(c) AS "masklen(cidr)",
  i AS inet, masklen(i) AS "masklen(inet)" FROM INET_TBL
  WHERE masklen(c) <= 8;