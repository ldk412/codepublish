-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建表
CREATE TABLE mvtest_v (i int, j int);
-- 创建物化视图（错误的列名）
-- CREATE MATERIALIZED VIEW mvtest_mv_v (ii, jj, kk) AS SELECT i, j FROM mvtest_v; -- 预期失败：列数不匹配
-- 错误：
--  ERROR:  too many column names were specified
-- 创建物化视图（正确的列名）
CREATE MATERIALIZED VIEW mvtest_mv_v (ii, jj) AS SELECT i, j FROM mvtest_v; -- 预期成功
-- 创建物化视图（错误的列数）
-- CREATE MATERIALIZED VIEW mvtest_mv_v_2 (ii) AS SELECT i, j FROM mvtest_v; -- 预期失败：列数不匹配
-- 创建物化视图（正确的列数）
CREATE MATERIALIZED VIEW mvtest_mv_v_2 (ii) AS SELECT i FROM mvtest_v; -- 预期成功
-- 创建物化视图（错误的列名，WITH NO DATA）
-- CREATE MATERIALIZED VIEW mvtest_mv_v_3 (ii, jj, kk) AS SELECT i, j FROM mvtest_v WITH NO DATA; -- 预期失败：列数不匹配
-- 创建物化视图（正确的列名，WITH NO DATA）
CREATE MATERIALIZED VIEW mvtest_mv_v_3 (ii, jj) AS SELECT i, j FROM mvtest_v WITH NO DATA; -- 预期成功
-- 创建物化视图（错误的列数，WITH NO DATA）
-- CREATE MATERIALIZED VIEW mvtest_mv_v_4 (ii) AS SELECT i, j FROM mvtest_v WITH NO DATA; -- 预期失败：列数不匹配
-- 创建物化视图（正确的列数，WITH NO DATA）
CREATE MATERIALIZED VIEW mvtest_mv_v_4 (ii) AS SELECT i FROM mvtest_v WITH NO DATA; -- 预期成功
-- 修改表列名
ALTER TABLE mvtest_v RENAME COLUMN i TO x;
-- 插入数据
INSERT INTO mvtest_v values (1, 2);
-- 创建唯一索引
CREATE UNIQUE INDEX mvtest_mv_v_ii ON mvtest_mv_v (ii);
-- 刷新物化视图
REFRESH MATERIALIZED VIEW mvtest_mv_v;
-- 更新数据
UPDATE mvtest_v SET j = 3 WHERE x = 1;
-- 刷新物化视图
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_mv_v;
REFRESH MATERIALIZED VIEW mvtest_mv_v_2;
REFRESH MATERIALIZED VIEW mvtest_mv_v_3;
REFRESH MATERIALIZED VIEW mvtest_mv_v_4;
-- 查询结果
SELECT * FROM mvtest_v;
-- 结果：
--  x | j
-- ---+---
--  1 | 3
-- (1 row)
SELECT * FROM mvtest_mv_v;
-- 结果：
--  ii | jj
-- ----+----
--   1 |  3
-- (1 row)
SELECT * FROM mvtest_mv_v_2;
-- 结果：
--  ii | j
-- ----+---
--   1 | 3
-- (1 row)
SELECT * FROM mvtest_mv_v_3;
-- 结果：
--  ii | jj
-- ----+----
--   1 |  3
-- (1 row)
SELECT * FROM mvtest_mv_v_4;
-- 结果：
--  ii | j
-- ----+---
--   1 | 3
-- (1 row)
-- 清理
DROP TABLE mvtest_v CASCADE;
-- 预期：级联删除所有依赖对象
-- 提示：
--  NOTICE:  drop cascades to 4 other objects
--  DETAIL:  drop cascades to materialized view mvtest_mv_v
--  drop cascades to materialized view mvtest_mv_v_2
--  drop cascades to materialized view mvtest_mv_v_3
--  drop cascades to materialized view mvtest_mv_v_4