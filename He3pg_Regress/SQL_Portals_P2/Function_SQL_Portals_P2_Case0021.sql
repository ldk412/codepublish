-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例21：声明游标，成功
DECLARE foo19 CURSOR FOR
   SELECT * FROM onek WHERE unique1 = 56;

