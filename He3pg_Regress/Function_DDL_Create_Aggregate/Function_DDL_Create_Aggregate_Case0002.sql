-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例2: 测试聚合函数的注释。预期结果：成功
--Step 1: 创建一个聚合函数
CREATE AGGREGATE newavg_wrong (int4) (
   sfunc = int4_avg_accum ,stype = _int8,
   finalfunc = int8_avg,
   initcond1 = '{0,0}'
);

--Step 2: 为聚合函数添加注释
COMMENT ON AGGREGATE newavg_wrong (int4) IS 'an agg comment';
COMMENT ON AGGREGATE newavg_wrong (int4) IS NULL;



