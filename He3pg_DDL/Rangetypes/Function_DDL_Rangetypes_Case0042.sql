-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select * from numrange_test where nr = '[1.1, 2.2)';
-- 结果：
--    nr     
-- -----------
--  [1.1,2.2)