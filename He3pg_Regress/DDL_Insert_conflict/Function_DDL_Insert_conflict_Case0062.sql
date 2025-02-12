-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 带有表达式的冲突，预期失败
insert into insertconflicttest values (22, 'Apricot') on conflict (upper(fruit)) do update set fruit = excluded.fruit;