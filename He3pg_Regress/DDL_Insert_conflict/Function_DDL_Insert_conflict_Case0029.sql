-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 测试单列冲突，预期成功
insert into insertconflicttest values (1, 'Apple') on conflict (key) do update set fruit = excluded.fruit;