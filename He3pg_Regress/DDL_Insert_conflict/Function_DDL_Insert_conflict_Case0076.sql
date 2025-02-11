-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建单列唯一索引
drop index if exists fruit_index;
create unique index fruit_index on insertconflicttest(fruit);