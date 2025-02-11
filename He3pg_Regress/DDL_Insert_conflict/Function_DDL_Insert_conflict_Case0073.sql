-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 删除带有表达式的复合键唯一索引
drop index if exists expr_comp_key_index;