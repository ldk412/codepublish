-- @testpoint: Regress, Function, DDL_Int8
-- @owner: zhangwenlin 
-- 类型转换和边界值检查，部分失败
-- 类型转换，成功
SELECT CAST(q1 AS int4) FROM int8_tbl WHERE q2 = 456;
SELECT CAST(q1 AS int2) FROM int8_tbl WHERE q2 = 456;
SELECT CAST('42'::int2 AS int8), CAST('-37'::int2 AS int8);

-- 类型转换，失败（预期：查询失败，因为值超出目标类型的范围）
-- SELECT CAST(q1 AS int4) FROM int8_tbl WHERE q2 <> 456;
-- SELECT CAST(q1 AS int2) FROM int8_tbl WHERE q2 <> 456;

-- 浮点数转换为int8，成功
SELECT CAST(q1 AS float4), CAST(q2 AS float8) FROM INT8_TBL;
SELECT CAST('36854775807.0'::float4 AS int8);

-- 浮点数转换为int8，失败（预期：查询失败，因为值超出int8范围）
-- SELECT CAST('922337203685477580700.0'::float8 AS int8);



-- OID转换为int8，失败（预期：查询失败，因为oid类型不能直接转换为int8）
-- SELECT oid::int8 FROM pg_class WHERE relname = 'pg_class';