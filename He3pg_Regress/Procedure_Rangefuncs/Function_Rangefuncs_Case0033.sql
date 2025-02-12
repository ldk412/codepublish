-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建基于返回多条复合类型的函数的视图并添加序号，成功
CREATE VIEW vw_getrngfunc AS SELECT * FROM getrngfunc5(1) WITH ORDINALITY AS t1(a,b,c,o);
-- 查询基于返回多条复合类型的函数的视图并添加序号，成功
SELECT * FROM vw_getrngfunc;
-- 删除基于返回多条复合类型的函数的视图并添加序号，成功
DROP VIEW vw_getrngfunc;