-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型输入解析器
select ' ( empty, empty )  '::textrange;
-- 结果：(" empty"," empty ")