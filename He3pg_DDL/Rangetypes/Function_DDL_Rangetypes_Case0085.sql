-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 查询范围类型数据
select * from numrange_test2 where nr = 'empty'::numrange;
-- 结果：
--  nr   
-- -------
--  empty