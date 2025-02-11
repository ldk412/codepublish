-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建视图 vw_ord 并使用多个函数，成功
CREATE TEMPORARY VIEW vw_ord AS SELECT * FROM (VALUES (1)) v(n) JOIN rows FROM(rngfunct(1), rngfunct(2)) WITH ORDINALITY AS z(a, b, c, d, ord) ON (n = ord);