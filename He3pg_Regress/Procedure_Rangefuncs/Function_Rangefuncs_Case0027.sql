-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 查询基于返回单个复合类型的函数的视图，成功
SELECT * FROM vw_getrngfunc;
-- 删除基于返回单个复合类型的函数的视图，成功
DROP VIEW vw_getrngfunc;
