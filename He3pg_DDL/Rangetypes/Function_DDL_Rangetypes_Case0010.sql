-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 测试范围类型输入解析器
select '(a,])'::textrange;
-- 错误信息：malformed range literal: "(a,])"