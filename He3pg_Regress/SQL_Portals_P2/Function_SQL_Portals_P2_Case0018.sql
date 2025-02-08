-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例18：声明游标，成功
DECLARE foo18 CURSOR FOR
   SELECT * FROM onek WHERE unique1 = 55;

