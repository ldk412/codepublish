-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3
-- 创建带有操作类和排序规则的唯一索引
drop index if exists op_index_key;
create unique index op_index_key on insertconflicttest(key, fruit text_pattern_ops);