-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例3：声明游标，成功
BEGIN;
DECLARE foo13 CURSOR FOR
   SELECT * FROM onek WHERE unique1 = 50;

