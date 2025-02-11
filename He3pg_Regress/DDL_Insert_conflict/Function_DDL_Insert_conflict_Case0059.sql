-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建带有表达式的唯一索引
drop index if exists expr_key_index;
create unique index expr_key_index on insertconflicttest(lower(fruit));