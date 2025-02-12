-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
SELECT * FROM numrange_test WHERE range_contained_by(numrange(-1e7,-10000.1), nr);
-- 结果：
--  nr  
-- ------
--  (,)
--  (,5)