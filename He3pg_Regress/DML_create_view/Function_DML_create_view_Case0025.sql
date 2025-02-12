-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 重命名表 tt1 为 a2，成功
ALTER TABLE tt1 RENAME TO a2;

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
--  SELECT a2.f1,
--     a2.f2,
--     a2.f3
--    FROM a2
--   WHERE (EXISTS ( SELECT 1
--            FROM a1
--           WHERE a2.f1 = a1.x1));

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
--    FROM a2 a1
--   WHERE (EXISTS ( SELECT 1
--            FROM a1 a1_1
--           WHERE a1.f1 = a1_1.x1));

\d+ aliased_view_3
-- 输出：
--                     View "testviewschm2.aliased_view_3"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   f1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT a2.f1,
--     a2.f2,
--     a2.f3
--    FROM a2
--   WHERE (EXISTS ( SELECT 1
--            FROM a1 a2_1
--           WHERE a2.f1 = a2_1.x1));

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
--            FROM a2
--           WHERE tt1.y1 = a2.f1));