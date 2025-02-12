-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 重命名表 temp_view_test.tt1 为 tmp1，成功
ALTER TABLE temp_view_test.tt1 RENAME TO tmp1;

-- 将表 tmp1 移动到模式 testviewschm2，成功
ALTER TABLE temp_view_test.tmp1 SET SCHEMA testviewschm2;

-- 重命名表 tmp1 为 tx1，成功
ALTER TABLE tmp1 RENAME TO tx1;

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
--  SELECT tx1.f1,
--     tx1.f2,
--     tx1.f3
--    FROM temp_view_test.tx1
--   WHERE (EXISTS ( SELECT 1
--            FROM tt1
--           WHERE tx1.f1 = tt1.x1));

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
--    FROM temp_view_test.tx1 a1
--   WHERE (EXISTS ( SELECT 1
--            FROM tt1
--           WHERE a1.f1 = tt1.x1));

\d+ aliased_view_3
-- 输出：
--                     View "testviewschm2.aliased_view_3"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   f1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT tx1.f1,
--     tx1.f2,
--     tx1.f3
--    FROM temp_view_test.tx1
--   WHERE (EXISTS ( SELECT 1
--            FROM tt1 a2
--           WHERE tx1.f1 = a2.x1));

\d+ aliased_view_4
-- 输出：
--                     View "testviewschm2.aliased_view_4"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Description 
-- --------+---------+-----------+----------+---------+----------+-------------
--   y1     | integer |           |          |         | plain    | 
--   f2     | integer |           |          |         | plain    | 
--   f3     | text    |           |          |         | extended | 
-- View definition:
--  SELECT tx1.y1,
--     tx1.f2,
--     tx1.f3
--    FROM tx1
--   WHERE (EXISTS ( SELECT 1
--            FROM temp_view_test.tx1 tx1_1
--           WHERE tx1.y1 = tx1_1.f1));