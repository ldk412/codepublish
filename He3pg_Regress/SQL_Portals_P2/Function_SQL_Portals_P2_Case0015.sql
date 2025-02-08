-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例15：声明游标，成功
DECLARE foo17 CURSOR FOR
   SELECT * FROM onek WHERE unique1 = 54;

