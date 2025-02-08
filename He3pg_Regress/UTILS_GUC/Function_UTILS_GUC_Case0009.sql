-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 9：在事务中使用 SET LOCAL 设置 vacuum_cost_delay
-- 预期：成功
BEGIN;
SET LOCAL vacuum_cost_delay TO 50;
SHOW vacuum_cost_delay;
COMMIT;