-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 创建临时表 quadtable，成功
drop table if exists quadtable;
create temp table quadtable(f1 int, q quad);
-- 清理资源
drop table  quadtable;

