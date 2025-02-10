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

-- 查询表 PATH_TBL 中的开放路径数据，成功
select '' as count, f1 as open_path from path_tbl where isopen(f1);
--预期结果：
-- count |         open_path
-- -- -------+---------------------------
--              [(1.0,2.0),(3.0,4.0)]
--              [(0.0,0.0),(3.0,0.0),(4.0,5.0),(1.0,6.0)]
--              [(1.0,2.0),(3.0,4.0)]
--              [(11.0,12.0),(13.0,14.0)]
-- (4 row)


-- 删除表，成功
DROP TABLE path_tbl;