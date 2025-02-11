-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 单列冲突，预期失败
insert into insertconflicttest values (5, 'Lemon') on conflict (fruit) do update set fruit = excluded.fruit;