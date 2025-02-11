-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
SELECT * FROM numrange_test WHERE 1.9 <@ nr;
-- 结果：
--    nr     
-- -----------
--  (,)
--  (,5)
--  [1.1,2.2)