-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 调用返回多条复合类型的函数并添加序号，成功
SELECT * FROM getrngfunc5(1) WITH ORDINALITY AS t1(a,b,c,o);
