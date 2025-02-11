-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--25：验证继承表的参数化追加计划
drop table if exists patest0 cascade;
drop index if exists patest2i;
create temp table patest0 (id, x) as
  select x, x from generate_series(0,1000) x;
create temp table patest1() inherits (patest0);
insert into patest1
  select x, x from generate_series(0,1000) x;
create temp table patest2() inherits (patest0);
insert into patest2
  select x, x from generate_series(0,1000) x;
create index patest0i on patest0(id);
create index patest1i on patest1(id);
create index patest2i on patest2(id);
analyze patest0;
analyze patest1;
analyze patest2;



drop index patest2i;



drop table patest0 cascade;