-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select * from numrange_test where nr < numrange(-1000.0, -1000.0,'[]');
-- 结果：
--  nr   
-- -------
--  (,)
--  (,5)
--  empty