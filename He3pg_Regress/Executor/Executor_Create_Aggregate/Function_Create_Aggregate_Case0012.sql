-- @testpoint: Regress, Function, Create_Aggregate
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;
-- 创建带有序列化和反序列化函数的聚合函数（失败：缺少反序列化函数）
-- CREATE AGGREGATE myavg (numeric)
-- (
-- 	stype = internal,
-- 	sfunc = numeric_avg_accum,
-- 	serialfunc = numeric_avg_serialize
-- );

-- 创建带有序列化和反序列化函数的聚合函数（失败：序列化函数参数不正确）
-- CREATE AGGREGATE myavg (numeric)
-- (
-- 	stype = internal,
-- 	sfunc = numeric_avg_accum,
-- 	serialfunc = numeric_avg_deserialize,
-- 	deserialfunc = numeric_avg_deserialize
-- );

-- 创建带有序列化和反序列化函数的聚合函数（失败：反序列化函数参数不正确）
-- CREATE AGGREGATE myavg (numeric)
-- (
-- 	stype = internal,
-- 	sfunc = numeric_avg_accum,
-- 	serialfunc = numeric_avg_serialize,
-- 	deserialfunc = numeric_avg_serialize
-- );

-- 创建带有序列化和反序列化函数的聚合函数（失败：合并函数参数不正确）
-- CREATE AGGREGATE myavg (numeric)
-- (
-- 	stype = internal,
-- 	sfunc = numeric_avg_accum,
-- 	serialfunc = numeric_avg_serialize,
-- 	deserialfunc = numeric_avg_deserialize,
-- 	combinefunc = int4larger
-- );

-- 创建带有序列化和反序列化函数的聚合函数（成功）
CREATE AGGREGATE myavg (numeric)
(
	stype = internal,
	sfunc = numeric_avg_accum,
	finalfunc = numeric_avg,
	serialfunc = numeric_avg_serialize,
	deserialfunc = numeric_avg_deserialize,
	combinefunc = numeric_avg_combine,
	finalfunc_modify = shareable  -- just to test a non-default setting
);

-- 确保所有函数已正确添加到目录中（成功）
SELECT aggfnoid, aggtransfn, aggcombinefn, aggtranstype::regtype,
       aggserialfn, aggdeserialfn, aggfinalmodify
FROM pg_aggregate
WHERE aggfnoid = 'myavg'::REGPROC;

-- 删除聚合函数（成功）
DROP AGGREGATE myavg (numeric);

     -- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;