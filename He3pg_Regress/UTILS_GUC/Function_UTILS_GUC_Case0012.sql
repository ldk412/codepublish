-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 12：在事务中使用 SET LOCAL 并回滚
-- 预期：成功（回滚后恢复原始值）
BEGIN;
SET LOCAL vacuum_cost_delay TO 60;
SET LOCAL datestyle = 'German';
SHOW vacuum_cost_delay;
SHOW datestyle;
ROLLBACK;
SHOW vacuum_cost_delay;
SHOW datestyle;