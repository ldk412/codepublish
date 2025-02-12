-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建带有操作类和排序规则的复合唯一索引
drop index if exists both_index_key;
create unique index both_index_key on insertconflicttest(key, fruit collate "C" text_pattern_ops);