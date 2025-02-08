-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang
-- 用例依赖之前的用例执行成功
-- 创建模式
CREATE SCHEMA mvtest_mvschema;
-- 将物化视图移动到新模式
ALTER MATERIALIZED VIEW mvtest_tvm SET SCHEMA mvtest_mvschema;
-- 检查物化视图的模式
\d+ mvtest_tvm
\d+ mvtest_tvmm
-- 设置搜索路径
SET search_path = mvtest_mvschema, public;
-- 检查物化视图的模式
\d+ mvtest_tvm
-- 预期：成功移动物化视图到新模式

-- 清理环境
DROP SCHEMA mvtest_mvschema CASCADE;