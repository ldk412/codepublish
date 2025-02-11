-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_text_tbl;
--创建表 spgist_text_tbl，成功
create table spgist_text_tbl(id int4, t text);

-- 测试用例：插入数据到 spgist_text_tbl，成功
insert into spgist_text_tbl (id, t)
select g, 'f' || repeat('o', 100) || g from generate_series(1, 10000) g
union all
select g, 'baaaaaaaaaaaaaar' || g from generate_series(1, 1000) g;

--清理资源，成功
drop table if exists spgist_text_tbl;