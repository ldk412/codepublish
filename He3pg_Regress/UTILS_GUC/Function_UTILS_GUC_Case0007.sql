-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 7：在事务外使用 SET LOCAL
-- 预期：失败（SET LOCAL 只能在事务块中使用）
SET LOCAL vacuum_cost_delay TO 50;