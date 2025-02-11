-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_box_tbl;
-- 创建表 spgist_box_tbl，成功
create table spgist_box_tbl(id serial, b box);


-- 测试用例：测试 rescan 路径，成功
select count(*)
  from (values (point(5,5)),(point(8,8)),(point(12,12))) v(p)
 where exists(select * from spgist_box_tbl b where b.b && box(v.p,v.p));
-- 预期结果：返回一行，count = 3


--清理资源，成功
drop table if exists spgist_box_tbl;