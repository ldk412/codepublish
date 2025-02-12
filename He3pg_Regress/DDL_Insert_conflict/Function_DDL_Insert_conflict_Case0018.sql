-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 删除索引
drop index if exists op_index_key;
drop index if exists collation_index_key;
drop index if exists both_index_key;
drop index if exists both_index_expr_key;