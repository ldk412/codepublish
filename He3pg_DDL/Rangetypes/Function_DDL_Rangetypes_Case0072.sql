-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select numrange(3.0, 70.0) &< numrange(6.6, 100.0);
-- 结果：t