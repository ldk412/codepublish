-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建单列唯一索引
drop index if exists key_index;
create unique index key_index on insertconflicttest(key);