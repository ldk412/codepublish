-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建基于返回单个复合类型的函数的视图，成功
CREATE VIEW vw_getrngfunc AS SELECT * FROM getrngfunc4(1);
