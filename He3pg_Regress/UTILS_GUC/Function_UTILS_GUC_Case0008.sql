-- @testpoint: Regress, Function, UTILS_GUC
-- @owner: wuxiaofeng 
-- 用例描述 8：在事务外使用 SET LOCAL 设置 datestyle
-- 预期：失败（SET LOCAL 只能在事务块中使用）
SET LOCAL datestyle = 'SQL';