-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例10: 测试有序集合聚合函数的重命名。预期结果：成功
--Step 1: 创建一个有序集合聚合函数
CREATE AGGREGATE my_percentile_disc(float8 ORDER BY anyelement) (
  stype = internal,
  sfunc = ordered_set_transition,
  finalfunc = percentile_disc_final,
  finalfunc_extra = true,
  finalfunc_modify = read_write
);

--Step 2: 重命名聚合函数
ALTER AGGREGATE my_percentile_disc(float8 ORDER BY anyelement)
  RENAME TO test_percentile_disc;



