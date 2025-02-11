-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 带有表达式的冲突，预期成功
insert into insertconflicttest values (21, 'Pomegranate') on conflict (lower(fruit), lower(fruit)) do update set fruit = excluded.fruit;