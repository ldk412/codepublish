-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建单列唯一索引
drop index if exists plain;
create unique index plain on insertconflicttest(key);