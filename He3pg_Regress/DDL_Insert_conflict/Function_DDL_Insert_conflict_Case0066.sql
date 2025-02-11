-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建复杂的表达式复合键唯一索引
drop index if exists tricky_expr_comp_key_index;
create unique index tricky_expr_comp_key_index on insertconflicttest(key, lower(fruit), upper(fruit));