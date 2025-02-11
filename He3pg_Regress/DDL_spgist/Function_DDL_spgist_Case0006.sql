-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_point_tbl;
-- 创建表 spgist_point_tbl，成功
create table spgist_point_tbl(id int4, p point);


-- 测试用例：插入更多数据，使索引变深，成功
insert into spgist_point_tbl (id, p)
select g, point(g*10, g*10) from generate_series(1, 10000) g;
insert into spgist_point_tbl (id, p)
select g+100000, point(g*10+1, g*10+1) from generate_series(1, 10000) g;


--清理资源，成功
drop table if exists spgist_point_tbl;