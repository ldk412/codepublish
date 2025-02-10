-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 测试立方根函数，成功
SELECT ||/ float8 '27' AS three;

-- 测试立方根运算，成功
SELECT '' AS five, f.f1, ||/f.f1 AS cbrt_f1 FROM FLOAT8_TBL f;