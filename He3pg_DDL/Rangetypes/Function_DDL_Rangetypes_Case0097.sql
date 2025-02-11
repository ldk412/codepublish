-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
SELECT * FROM textrange_test WHERE range_contained_by(textrange('0','9'), tr);
-- 结果：
--  tr  
-- ------
--  (,)
--  (,q)