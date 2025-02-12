-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 目标表别名测试，预期失败
insert into insertconflicttest AS ict values (6, 'Passionfruit') on conflict (key) do update set fruit = insertconflicttest.fruit;