-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select numrange(1.0, 2.0) + numrange(2.5, 3.0); -- should fail
-- 错误信息：result of range union would not be contiguous