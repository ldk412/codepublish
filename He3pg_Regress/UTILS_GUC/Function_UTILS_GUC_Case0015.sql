-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 15：在事务中使用 SET LOCAL 和 RELEASE SAVEPOINT
-- 预期：成功
BEGIN;
SET LOCAL vacuum_cost_delay TO 30;
SET LOCAL datestyle = 'Postgres, MDY';
SAVEPOINT sp;
RELEASE SAVEPOINT sp;
SHOW vacuum_cost_delay;
SHOW datestyle;
COMMIT;