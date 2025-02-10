-- @testpoint: Regress, Function, DDL_path
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists path_tbl;
-- 创建表，成功
create table path_tbl (f1 path);

-- 插入不合法的路径数据，失败
 insert into path_tbl values ('[(,2),(3,4)]');
-- 预期结果：失败  ERROR: invalid input syntax for type path: "[(,2),(3,4)]"
 insert into path_tbl values ('[(1,2),(3,4)');
--预期结果：失败   ERROR: invalid input syntax for type path: "[(1,2),(3,4)"

-- 删除表，成功
DROP TABLE path_tbl;