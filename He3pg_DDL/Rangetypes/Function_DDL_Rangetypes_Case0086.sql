-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 查询范围类型数据
select * from numrange_test2 where nr = numrange(1.1, 2.2);
-- 结果：
--    nr     
-- -----------
--  [1.1,2.2)
--  [1.1,2.2)