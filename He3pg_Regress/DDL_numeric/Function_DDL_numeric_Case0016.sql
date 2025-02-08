-- @testpoint: Regress, Function, DDL_numeric
-- @owner:jiamin
-- 检查width_bucket()函数，成功
-- 错误测试
-- 预期结果：失败
SELECT width_bucket(5.0, 3.0, 4.0, 0);
-- 预期结果：ERROR: count must be greater than zero
SELECT width_bucket(5.0, 3.0, 4.0, -5);
-- 预期结果：ERROR: count must be greater than zero
SELECT width_bucket(3.5, 3.0, 3.0, 888);
-- 预期结果：ERROR: lower bound cannot equal upper bound
SELECT width_bucket(5.0::float8, 3.0::float8, 4.0::float8, 0);
-- 预期结果：ERROR: count must be greater than zero
SELECT width_bucket(5.0::float8, 3.0::float8, 4.0::float8, -5);
-- 预期结果：ERROR: count must be greater than zero
SELECT width_bucket(3.5::float8, 3.0::float8, 3.0::float8, 888);
-- 预期结果：ERROR: lower bound cannot equal upper bound
SELECT width_bucket('NaN', 3.0, 4.0, 888);
-- 预期结果：ERROR: operand, lower bound, and upper bound cannot be NaN
SELECT width_bucket(0::float8, 'NaN', 4.0::float8, 888);
-- 预期结果：ERROR: operand, lower bound, and upper bound cannot be NaN