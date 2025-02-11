-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 复合键冲突，预期成功
insert into insertconflicttest values (8, 'Lime') on conflict (fruit, key) do update set fruit = excluded.fruit;