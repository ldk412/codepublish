-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select range_adjacent(numrange(2.0, 3.0), numrange(3.1, null));
-- 结果：f