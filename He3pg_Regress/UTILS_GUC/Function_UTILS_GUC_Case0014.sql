-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 14：在事务中使用 SET LOCAL 和多个 SAVEPOINT
-- 预期：成功
BEGIN;
SET vacuum_cost_delay TO 70;
SET datestyle = 'MDY';
SAVEPOINT first_sp;
SET LOCAL vacuum_cost_delay TO 80;
SET LOCAL datestyle = 'German, DMY';
SAVEPOINT second_sp;
SET LOCAL vacuum_cost_delay TO 90;
SET LOCAL datestyle = 'SQL, YMD';
SAVEPOINT third_sp;
SET LOCAL vacuum_cost_delay TO 100;
SET LOCAL datestyle = 'Postgres, MDY';
ROLLBACK TO third_sp;
ROLLBACK TO second_sp;
ROLLBACK TO first_sp;
ROLLBACK;