-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 复合键冲突，预期失败
insert into insertconflicttest values (11, 'Cherry') on conflict (key, lower(fruit)) do update set fruit = excluded.fruit;