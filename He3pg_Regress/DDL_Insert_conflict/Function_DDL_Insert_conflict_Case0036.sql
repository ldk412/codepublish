-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 复合键冲突，预期失败
insert into insertconflicttest values (4, 'Mango') on conflict (fruit, key) do update set fruit = excluded.fruit;