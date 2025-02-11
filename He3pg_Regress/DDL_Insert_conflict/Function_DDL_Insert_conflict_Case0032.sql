-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3
-- 在 RETURNING 子句中引用 EXCLUDED.*，ON CONFLICT 子句之外引用了 excluded，预期失败
insert into insertconflicttest values (1, 'Apple') on conflict (key) do update set fruit = excluded.fruit RETURNING excluded.fruit;