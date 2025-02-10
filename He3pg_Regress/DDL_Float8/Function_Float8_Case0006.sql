-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao 
-- 测试无穷与数字的加法，成功
SELECT 'Infinity'::float8 + 100.0;

-- 测试无穷与无穷的除法，成功
SELECT 'Infinity'::float8 / 'Infinity'::float8;

-- 测试NaN与NaN的除法，成功
SELECT 'nan'::float8 / 'nan'::float8;

-- 测试NaN与数字的转换，成功
SELECT 'nan'::numeric::float8;