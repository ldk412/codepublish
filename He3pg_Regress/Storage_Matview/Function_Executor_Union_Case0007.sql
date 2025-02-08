-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 检查物化视图的计划信息（依赖上一条用例创建成功的视图)
\d+ mvtest_tvm
\d+ mvtest_tvvm
\d+ mvtest_bb
-- 预期：成功显示物化视图的详细信息
--                            Materialized view "public.mvtest_tvm"
--  Column |  Type   | Collation | Nullable | Default | Storage  | Stats target | Description
-- --------+---------+-----------+----------+---------+----------+--------------+-------------
--  type   | text    |           |          |         | extended |              |
--  totamt | numeric |           |          |         | main     |              |
-- View definition:
--  SELECT mvtest_tv.type,
--     mvtest_tv.totamt
--    FROM mvtest_tv
--   ORDER BY mvtest_tv.type;
