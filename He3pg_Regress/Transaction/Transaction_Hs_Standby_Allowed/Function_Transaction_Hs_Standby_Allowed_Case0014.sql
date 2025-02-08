-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 在事务中查询表 hs2 并释放保存点
BEGIN;
SAVEPOINT s;
SELECT count(*) AS should_be_2 FROM hs2;
RELEASE SAVEPOINT s;
COMMIT;
-- 预期：成功查询并释放保存点
-- 结果：
--  should_be_2
-- -------------
--            2
-- (1 row)