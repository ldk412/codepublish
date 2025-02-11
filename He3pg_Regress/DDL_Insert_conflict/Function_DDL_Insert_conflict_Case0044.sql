-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 复合键冲突，预期成功
insert into insertconflicttest values (7, 'Raspberry') on conflict (key, fruit) do update set fruit = excluded.fruit;
