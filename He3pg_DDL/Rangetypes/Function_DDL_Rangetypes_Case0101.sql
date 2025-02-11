-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select * from textrange_test where tr = '["b","g")';
-- 结果：
--  tr   
-- -------
--  [b,g)