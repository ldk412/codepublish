-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 在事务中查询表 hs1 并回滚到保存点
BEGIN;
SAVEPOINT s;
SELECT count(*) AS should_be_1 FROM hs1;
ROLLBACK TO SAVEPOINT s;
COMMIT;
-- 预期：成功查询并回滚到保存点
-- 结果：
--  should_be_1
-- -------------
--            1
-- (1 row)