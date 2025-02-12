-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists quadtable;
drop type if exists quad;
drop type if exists complex;
-- 创建复合类型 complex，成功
create type complex as (r float8, i float8);
-- 测试创建嵌套复合类型 quad，成功
create type quad as (c1 complex, c2 complex);
-- 创建临时表 quadtable，成功
create temp table quadtable(f1 int, q quad);
--向 quadtable 表中插入数据，成功
insert into quadtable values (1, ((3.3,4.4),(5.5,6.6)));
insert into quadtable values (2, ((null,4.4),(5.5,6.6)));



-- 测试向 quadtable 表中插入部分字段的数据，成功
insert into quadtable (f1, q.c1.r, q.c2.i) values(44,55,66);


-- 清理资源
drop table  quadtable;
drop type  quad;
drop type  complex;
