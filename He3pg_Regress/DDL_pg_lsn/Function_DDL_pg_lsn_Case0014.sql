-- @testpoint: Regress, Function, DDL_pg_lsn
-- @owner:jiamin

-- 测试 pg_lsn 类型的 btree 和 hash 操作类，成功
-- 测试查询计划
explain (costs off)
select distinct (i || '/' || j)::pg_lsn f
  from generate_series(1, 10) i,
       generate_series(1, 10) j,
       generate_series(1, 5) k
  where i <= 10 and j > 0 and j <= 10
  order by f;