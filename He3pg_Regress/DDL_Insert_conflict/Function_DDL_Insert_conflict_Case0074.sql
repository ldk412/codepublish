-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 删除复杂的表达式复合键唯一索引
drop index if exists tricky_expr_comp_key_index;