-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型输入解析器
select '[z,a]'::textrange;
-- 错误信息：range lower bound must be less than or equal to range upper bound