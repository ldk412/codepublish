-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 在 UPDATE 中引用不存在的 EXCLUDED.* 列，预期失败
insert into insertconflicttest values (1, 'Apple') on conflict (key) do update set fruit = excluded.fruitt;