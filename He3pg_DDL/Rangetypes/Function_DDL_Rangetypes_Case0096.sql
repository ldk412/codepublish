-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
SELECT * FROM textrange_test WHERE tr @> textrange('a', 'z');
-- 结果：
--  tr  
-- ------
--  (,)
--  [a,)