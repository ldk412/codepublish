-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 验证 generate_series 函数，成功
SELECT * FROM generate_series(11, 14) WITH ORDINALITY AS s;