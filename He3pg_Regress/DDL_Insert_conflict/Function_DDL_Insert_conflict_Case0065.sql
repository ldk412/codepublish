-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建带有表达式的复合键唯一索引
drop index if exists expr_comp_key_index;
create unique index expr_comp_key_index on insertconflicttest(key, lower(fruit));