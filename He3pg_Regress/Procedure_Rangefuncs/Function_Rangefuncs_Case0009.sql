-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;



-- 验证 unnest 函数并使用 WITH ORDINALITY，成功
SELECT * FROM unnest(array[10, 20], array['foo', 'bar'], array[1.0]) WITH ORDINALITY AS z(a, b, c, ord);