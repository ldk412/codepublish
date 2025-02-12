-- @testpoint: Regress, Function, DDL_path
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists path_tbl;
-- 创建表，成功
create table path_tbl (f1 path);
-- 插入合法的闭合路径数据，成功
insert into path_tbl values ('((1,2),(3,4))');
insert into path_tbl values ('((1,2),(3,4))');
insert into path_tbl values ('((11,12),(13,14))');

-- 查询表 PATH_TBL 中的闭合路径数据，成功
select '' as count, f1 as closed_path from path_tbl where isclosed(f1);
--预期结果：
-- count |          closed_path
-- -------+---------------------------
--             ((1.0,2.0),(3.0,4.0))
--             ((1.0,2.0),(3.0,4.0))
--             ((11.0,12.0),(13.0,14.0))
-- (3 row)

-- 删除表，成功
DROP TABLE path_tbl;