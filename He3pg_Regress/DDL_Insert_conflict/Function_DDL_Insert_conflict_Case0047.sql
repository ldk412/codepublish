-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 复合键冲突，预期失败
insert into insertconflicttest values (10, 'Blueberry') on conflict (key, key, key) do update set fruit = excluded.fruit;