-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例27：声明游标，成功
DECLARE foo21 CURSOR FOR
   SELECT * FROM onek WHERE unique1 = 58;

