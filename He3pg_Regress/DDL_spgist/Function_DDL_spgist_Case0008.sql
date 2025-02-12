-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_point_tbl;
-- 创建表 spgist_point_tbl，成功
create table spgist_point_tbl(id int4, p point);
-- 插入数据，成功
insert into spgist_point_tbl (id, p)
select g+100000, point(g*10+1, g*10+1) from generate_series(1, 10000) g;

-- 测试用例：删除部分集中数据，成功
delete from spgist_point_tbl where id < 10000;
-- 执行 vacuum 操作，成功
vacuum spgist_point_tbl;

--清理资源，成功
drop table if exists spgist_point_tbl;