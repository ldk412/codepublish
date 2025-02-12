-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建部分唯一索引
drop index if exists partial_key_index;
create unique index partial_key_index on insertconflicttest(key) where fruit like '%berry';