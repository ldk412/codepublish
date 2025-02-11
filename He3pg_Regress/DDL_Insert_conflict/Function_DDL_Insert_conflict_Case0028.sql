-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 测试单列冲突，预期失败：缺少唯一索引推断
insert into insertconflicttest values (1, 'Apple') on conflict do update set fruit = excluded.fruit;