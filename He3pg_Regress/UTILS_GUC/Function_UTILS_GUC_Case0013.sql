-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 13：在事务中使用 SET LOCAL 和 SAVEPOINT
-- 预期：成功
BEGIN;
SET vacuum_cost_delay TO 70;
SET datestyle = 'MDY';
SAVEPOINT first_sp;
SET LOCAL vacuum_cost_delay TO 80;
SET LOCAL datestyle = 'German, DMY';
SHOW vacuum_cost_delay;
SHOW datestyle;
ROLLBACK TO first_sp;
SHOW vacuum_cost_delay;
SHOW datestyle;
COMMIT;