-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--11：测试最大值和最小值
-- 预期：成功
SELECT max(i) AS max, min(i) AS min FROM INET_TBL;
SELECT max(c) AS max, min(c) AS min FROM INET_TBL;