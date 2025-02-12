-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select * from numrange_test where nr <= 'empty';
-- 结果：
--  nr   
-- -------
--  empty