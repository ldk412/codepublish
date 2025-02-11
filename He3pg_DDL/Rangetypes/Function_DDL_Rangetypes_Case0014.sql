-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型输入解析器
select ' ( " a " " a ", " z " " z " )  '::textrange;
-- 结果：("  a   a ","  z   z  ")