-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 调用函数 rngfunct 并使用 WITH ORDINALITY 和条件过滤，成功
SELECT * FROM rngfunct(1) WITH ORDINALITY AS z(a, b, ord) WHERE b > 100;