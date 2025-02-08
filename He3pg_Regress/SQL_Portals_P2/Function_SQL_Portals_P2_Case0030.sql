-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例30：声明游标，成功
DECLARE foo22 CURSOR FOR
   SELECT * FROM onek WHERE unique1 = 59;

