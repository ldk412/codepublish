-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 查询视图定义，成功
\d+ aliased_view_1
-- 输出：
--                     View "testviewschm2.aliased_view_1"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   f1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT tt1.f1,
--     tt1.f2,
--     tt1.f3
--    FROM tt1
--   WHERE (EXISTS ( SELECT 1
--            FROM tx1
--           WHERE tt1.f1 = tx1.x1));

\d+ aliased_view_2
-- 输出：
--                     View "testviewschm2.aliased_view_2"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   f1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT a1.f1,
--     a1.f2,
--     a1.f3
--    FROM tt1 a1
--   WHERE (EXISTS ( SELECT 1
--            FROM tx1
--           WHERE a1.f1 = tx1.x1));

\d+ aliased_view_3
-- 输出：
--                     View "testviewschm2.aliased_view_3"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   f1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT tt1.f1,
--     tt1.f2,
--     tt1.f3
--    FROM tt1
--   WHERE (EXISTS ( SELECT 1
--            FROM tx1 a2
--           WHERE tt1.f1 = a2.x1));

\d+ aliased_view_4
-- 输出：
--                     View "testviewschm2.aliased_view_4"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   y1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT tt1.y1,
--     tt1.f2,
--     tt1.f3
--    FROM temp_view_test.tt1
--   WHERE (EXISTS ( SELECT 1
--            FROM tt1 tt1_1
--           WHERE tt1.y1 = tt1_1.f1));