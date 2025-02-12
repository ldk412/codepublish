-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_point_tbl;
-- 创建表 spgist_point_tbl，成功
create table spgist_point_tbl(id int4, p point);
--插入少量数据，成功
insert into spgist_point_tbl (id, p)
select g, point(g*10, g*10) from generate_series(1, 10) g;


--测试用例： 删除部分数据，成功
delete from spgist_point_tbl where id < 5;

--清理资源，成功
drop table if exists spgist_point_tbl;