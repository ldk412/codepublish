-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select numrange(2.0, 1.0);
-- 错误信息：range lower bound must be less than or equal to range upper bound