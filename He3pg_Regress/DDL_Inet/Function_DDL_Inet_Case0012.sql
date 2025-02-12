-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--9：测试 CIDR 和 INET 的相等性
-- 预期：成功
SELECT '' AS six, c AS cidr, i AS inet FROM INET_TBL
  WHERE c = i;