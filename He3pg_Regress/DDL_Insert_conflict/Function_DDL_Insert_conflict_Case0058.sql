-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 删除部分索引
drop index if exists part_comp_key_index;
drop index if exists expr_part_comp_key_index;