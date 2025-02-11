-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建带有排序规则的唯一索引
drop index if exists collation_index_key;
create unique index collation_index_key on insertconflicttest(key, fruit collate "C");