-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建视图 unspecified_types，成功
CREATE VIEW unspecified_types AS
  SELECT 42 as i, 42.5 as num, 'foo' as u, 'foo'::unknown as u2, null as n;

-- 查询视图定义，成功
\d+ unspecified_types
-- 输出：
--                   View "testviewschm2.unspecified_types"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   i     | integer |           |          |         | plain    | 
--   num   | numeric |           |          |         | main     | 
--   u     | text    |           |          |         | extended | 
--   u2    | text    |           |          |         | extended | 
--   n     | text    |           |          |         | extended | 
-- View definition:
--  SELECT 42 AS i,
--     42.5 AS num,
--     'foo'::text AS u,
--     'foo'::text AS u2,
--     NULL::text AS n;

-- 查询视图数据，成功
SELECT * FROM unspecified_types;
-- 输出：
--   i  | num  |  u  | u2  | n 
-- ----+------+-----+-----+---
--  42 | 42.5 | foo | foo | 
-- (1 row)