-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 在可重复读事务中查询表 hs1
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT count(*) AS should_be_1 FROM hs1;
-- 预期：成功查询，返回 1 行
-- 结果：
--  should_be_1
-- -------------
--            1
-- (1 row)
COMMIT;