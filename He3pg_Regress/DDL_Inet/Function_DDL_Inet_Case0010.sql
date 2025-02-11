-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--7：测试掩码长度
-- 预期：成功
SELECT '' AS ten, c AS cidr, masklen(c) AS "masklen(cidr)",
  i AS inet, masklen(i) AS "masklen(inet)" FROM INET_TBL;