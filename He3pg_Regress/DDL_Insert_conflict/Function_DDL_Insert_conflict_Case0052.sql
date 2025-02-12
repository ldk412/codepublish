-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 部分索引冲突，预期失败
insert into insertconflicttest values (13, 'Grape') on conflict (key, fruit) do update set fruit = excluded.fruit;