-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select numrange(4.5, 5.5, '[]') && numrange(5.5, 6.5);
-- 结果：t