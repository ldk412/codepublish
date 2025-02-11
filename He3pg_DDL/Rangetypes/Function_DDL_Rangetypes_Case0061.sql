-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型操作符
select numrange(0.1, 10.1) <@ numrange(1.1,3.3);
-- 结果：f