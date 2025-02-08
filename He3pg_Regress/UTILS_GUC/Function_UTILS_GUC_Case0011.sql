-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 11：在事务中使用 SET LOCAL 并提交
-- 预期：成功
BEGIN;
SET LOCAL vacuum_cost_delay TO 50;
SET LOCAL datestyle = 'SQL';
SHOW vacuum_cost_delay;
SHOW datestyle;
COMMIT;