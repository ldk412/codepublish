-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang
-- 创建未初始化的物化视图
EXPLAIN (costs off)
    CREATE MATERIALIZED VIEW mvtest_tm AS SELECT type, sum(amt) AS totamt FROM mvtest_t GROUP BY type WITH NO DATA;
CREATE MATERIALIZED VIEW mvtest_tm AS SELECT type, sum(amt) AS totamt FROM mvtest_t GROUP BY type WITH NO DATA;
-- 刷新物化视图
REFRESH MATERIALIZED VIEW mvtest_tm;
-- 检查物化视图是否已填充
SELECT relispopulated FROM pg_class WHERE oid = 'mvtest_tm'::regclass;
-- 查询物化视图
SELECT * FROM mvtest_tm ORDER BY type;
-- 预期：成功刷新物化视图，查询到结果
-- 为物化视图创建唯一索引
CREATE UNIQUE INDEX mvtest_tm_type ON mvtest_tm (type);
-- 查询物化视图
SELECT * FROM mvtest_tm ORDER BY type;
-- 预期：成功创建唯一索引，查询结果不变
-- 结果：
--  type | totamt
-- ------+--------
--  x    |      5
--  y    |     12
--  z    |     11
-- (3 rows)

-- 清理环境
-- DROP MATERIALIZED VIEW mvtest_tm CASCADE;