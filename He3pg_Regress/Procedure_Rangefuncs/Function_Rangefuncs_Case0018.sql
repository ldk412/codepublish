-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 调用返回单条文本的函数，成功
SELECT * FROM getrngfunc3(1) AS t1;
