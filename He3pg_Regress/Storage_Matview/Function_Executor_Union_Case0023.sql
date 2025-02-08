-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 创建物化视图
CREATE MATERIALIZED VIEW mv_unspecified_types AS
  SELECT 42 as i, 42.5 as num, 'foo' as u, 'foo'::unknown as u2, null as n;
-- 查询物化视图
\d+ mv_unspecified_types
-- 预期：成功创建物化视图，未知类型被转换为文本
-- 结果：
--                      Materialized view "public.mv_unspecified_types"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  i      | integer |           |          |         | plain    |              |
--  num    | numeric |           |          |         | main     |              |
--  u      | text    |           |          |         | extended |              |
--  u2     | text    |           |          |         | extended |              |
--  n      | text    |           |          |         | extended |              |
-- View definition:
--  SELECT 42 AS i,
--     42.5 AS num,
--     'foo'::text AS u,
--     'foo'::text AS u2,
--     NULL::text AS n;
-- 查询物化视图
SELECT * FROM mv_unspecified_types;
-- 结果：
--  i  | num  |  u  | u2  | n
-- ----+------+-----+-----+---
--  42 | 42.5 | foo | foo |
-- (1 row)
-- 清理
DROP MATERIALIZED VIEW mv_unspecified_types;
-- 预期：成功删除物化视图