-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 预期错误：测试范围类型输入解析器
select '[a,z) - '::textrange;
-- 错误信息：malformed range literal: "[a,z) - "