-- @testpoint: Regress, Function, DDL_path
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists path_tbl;
-- 创建表，成功
create table path_tbl (f1 path);
-- 删除表，成功
DROP TABLE path_tbl;