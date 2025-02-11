-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 创建表
DROP TABLE IF EXISTS insertconflicttest;
create table insertconflicttest(key int4, fruit text);