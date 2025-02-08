-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 删除不存在的物化视图
DROP MATERIALIZED VIEW IF EXISTS no_such_mv;
-- 预期：成功执行，无错误
-- 提示：
--  NOTICE:  materialized view "no_such_mv" does not exist, skipping