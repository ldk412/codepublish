-- @testpoint: Regress, Function, DDL_numeric
-- @owner:jiamin
-- 检查NaN和无穷大的转换行为，成功
SELECT 'NaN'::float8::numeric;
-- 预期结果：NaN
SELECT 'Infinity'::float8::numeric;
-- 预期结果：ERROR: cannot convert infinity to numeric
SELECT '-Infinity'::float8::numeric;
-- 预期结果：ERROR: cannot convert infinity to numeric
SELECT 'NaN'::float4::numeric;
-- 预期结果：NaN
SELECT 'Infinity'::float4::numeric;
-- 预期结果：ERROR: cannot convert infinity to numeric
SELECT '-Infinity'::float4::numeric;
-- 预期结果：ERROR: cannot convert infinity to numeric