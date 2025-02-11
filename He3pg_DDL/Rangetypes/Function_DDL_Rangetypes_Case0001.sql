-- @testpoint: Regress, Function, DDL_Rangetypes
-- @owner: liangjingwen 
-- 创建范围类型
create type textrange as range (subtype=text, collation="C");