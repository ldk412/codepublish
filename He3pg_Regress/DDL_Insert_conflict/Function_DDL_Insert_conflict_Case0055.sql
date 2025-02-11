-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 部分索引冲突，预期失败
insert into insertconflicttest values (16, 'Melon') on conflict (key, key, key) do update set fruit = excluded.fruit;