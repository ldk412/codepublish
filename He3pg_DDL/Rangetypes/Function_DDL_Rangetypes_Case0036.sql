-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
SELECT * FROM numrange_test WHERE range_contains(nr, numrange(1.9,1.91));
-- 结果：
--    nr     
-- -----------
--  (,)
--  (,5)
--  [1.1,2.2)