-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建复合键唯一索引
drop index if exists comp_key_index;
create unique index comp_key_index on insertconflicttest(key, fruit);