-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;




-- 测试幂运算，成功
SELECT power(float8 '144', float8 '0.5');

-- 测试NaN的幂运算，成功
SELECT power(float8 'NaN', float8 '0.5');

-- 测试幂运算，成功
SELECT power(float8 '144', float8 'NaN');

-- 测试NaN的幂运算，成功
SELECT power(float8 'NaN', float8 'NaN');

-- 测试幂运算，成功
SELECT power(float8 '-1', float8 'NaN');

-- 测试幂运算，成功
SELECT power(float8 '1', float8 'NaN');

-- 测试幂运算，成功
SELECT power(float8 'NaN', float8 '0');