-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 验证 generate_series 函数并使用 WITH ORDINALITY，成功
SELECT row_to_json(s.*) FROM generate_series(11, 14) WITH ORDINALITY AS s;