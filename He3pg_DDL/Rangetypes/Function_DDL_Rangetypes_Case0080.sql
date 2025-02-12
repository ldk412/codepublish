-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select range_merge(numrange(1.0, 2.0), numrange(2.5, 3.0)); -- shouldn't fail
-- 结果：[1.0,3.0)