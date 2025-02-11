-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 测试带有表达式的复合键冲突，预期不推断复杂索引
explain (costs off) insert into insertconflicttest values (26, 'Fig') on conflict (lower(fruit), key, lower(fruit), key) do update set fruit = excluded.fruit;