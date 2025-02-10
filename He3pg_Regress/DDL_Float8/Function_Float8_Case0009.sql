-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;




-- 测试绝对值函数，成功
SELECT '' AS five, f.f1, @f.f1 AS abs_f1
   FROM FLOAT8_TBL f;

-- 测试截断函数，成功
SELECT '' AS five, f.f1, trunc(f.f1) AS trunc_f1
   FROM FLOAT8_TBL f;

-- 测试四舍五入函数，成功
SELECT '' AS five, f.f1, round(f.f1) AS round_f1
   FROM FLOAT8_TBL f;

-- 测试向上取整函数，成功
SELECT ceil(f1) as ceil_f1 from float8_tbl f;

-- 测试向下取整函数，成功
SELECT floor(f1) as floor_f1 from float8_tbl f;

-- 测试符号函数，成功
SELECT sign(f1) as sign_f1 from float8_tbl f;

-- 测试平方根函数，成功
SELECT sqrt(float8 '64') AS eight;

-- 测试平方根运算符，成功
SELECT |/ float8 '64' AS eight;

-- 测试平方根运算，成功
SELECT '' AS three, f.f1, |/f.f1 AS sqrt_f1
   FROM FLOAT8_TBL f
   WHERE f.f1 > '0.0';