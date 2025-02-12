-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select int4range(1, 10, '[]');
-- 结果：[1,11)