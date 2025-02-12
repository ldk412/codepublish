-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 拼写错误的列名，预期失败
insert into insertconflicttest values (1, 'Apple') on conflict (keyy) do update set fruit = excluded.fruit;