-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 查询范围类型数据
select * from numrange_test2 where nr = numrange(1.1, 2.3);
-- 结果：无匹配行