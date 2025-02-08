-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建表
CREATE TABLE mvtest_boxes (id serial primary key, b box);
-- 插入数据
INSERT INTO mvtest_boxes (b) VALUES
  ('(32,32),(31,31)'),
  ('(2.0000004,2.0000004),(1,1)'),
  ('(1.9999996,1.9999996),(1,1)');
-- 创建物化视图
CREATE MATERIALIZED VIEW mvtest_boxmv AS SELECT * FROM mvtest_boxes;
-- 创建唯一索引
CREATE UNIQUE INDEX mvtest_boxmv_id ON mvtest_boxmv (id);
-- 更新数据
UPDATE mvtest_boxes SET b = '(2,2),(1,1)' WHERE id = 2;
-- 刷新物化视图
REFRESH MATERIALIZED VIEW CONCURRENTLY mvtest_boxmv;
-- 查询物化视图
SELECT * FROM mvtest_boxmv ORDER BY id;
-- 预期：成功刷新物化视图
-- 结果：
--  id |              b
-- ----+-----------------------------
--   1 | (32,32),(31,31)
--   2 | (2,2),(1,1)
--   3 | (1.9999996,1.9999996),(1,1)
-- (3 rows)
-- 清理
DROP TABLE mvtest_boxes CASCADE;
-- 预期：级联删除物化视图
-- 提示：
--  NOTICE:  drop cascades to materialized view mvtest_boxmv