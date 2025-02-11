-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_box_tbl;
-- 创建表 spgist_box_tbl，成功
create table spgist_box_tbl(id serial, b box);


-- 测试用例：插入数据到 spgist_box_tbl，成功
insert into spgist_box_tbl(b)
select box(point(i,j),point(i+s,j+s))
  from generate_series(1,100,5) i,
       generate_series(1,100,5) j,
       generate_series(1,10) s;


--清理资源，成功
drop table if exists spgist_box_tbl;