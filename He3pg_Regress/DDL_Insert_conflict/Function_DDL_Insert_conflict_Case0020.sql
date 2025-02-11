-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 测试交叉匹配的冲突，预期失败：无法推断唯一索引

explain (costs off) insert into insertconflicttest values(0, 'Crowberry') on conflict (lower(fruit) text_pattern_ops, upper(fruit) collate "C") do nothing;