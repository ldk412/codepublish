-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select range_minus(numrange(10.1,12.2,'[]'), numrange(110.0,120.2,'(]'));
-- 结果：[10.1,12.2]