-- @testpoint: Regress, Function, DDL_path
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists path_tbl;
-- 创建表，成功
create table path_tbl (f1 path);

-- 插入合法的开放路径数据，成功
insert into path_tbl values ('[(1,2),(3,4)]');
insert into path_tbl values ('[(0,0),(3,0),(4,5),(1,6)]');
insert into path_tbl values ('[(1,2),(3,4)]');
insert into path_tbl values ('[(11,12),(13,14)]');

-- 删除表，成功
DROP TABLE path_tbl;

