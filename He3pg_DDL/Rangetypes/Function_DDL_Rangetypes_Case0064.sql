-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select numrange(1.1, 2.2,'[]') - numrange(2.0, 3.0);
-- 结果：[1.1,2.0)