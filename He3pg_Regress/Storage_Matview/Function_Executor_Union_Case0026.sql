-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 开始事务
BEGIN;
-- 创建函数
CREATE FUNCTION mvtest_func()
  RETURNS void AS $$
BEGIN
  CREATE MATERIALIZED VIEW mvtest1 AS SELECT 1 AS x;
  CREATE MATERIALIZED VIEW mvtest2 AS SELECT 1 AS x WITH NO DATA;
END;
$$ LANGUAGE plpgsql;
-- 执行函数
SELECT mvtest_func();
-- 查询物化视图
SELECT * FROM mvtest1;
-- 结果：
--  x
-- ---
--  1
-- (1 row)
SELECT * FROM mvtest2;
-- 预期：物化视图未初始化，查询时会报错
-- 错误：
--  ERROR:  materialized view "mvtest2" has not been populated
--  HINT:  Use the REFRESH MATERIALIZED VIEW command.
-- 回滚事务
ROLLBACK;
-- 预期：成功回滚事务，物化视图被删除