-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 插入多行数据并更新冲突行，预期成功
insert into insertconflicttest
values (1, 'Apple'), (2, 'Orange')
on conflict (key) do update set (fruit, key) = (excluded.fruit, excluded.key);