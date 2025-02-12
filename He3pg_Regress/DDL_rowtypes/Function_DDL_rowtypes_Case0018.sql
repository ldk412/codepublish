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


-- 测试从 quadtable 表中访问嵌套复合类型字段，预期失败
select f1, q.c1 from quadtable; -- fails, q is a table reference
-- ERROR:  missing FROM-clause entry for table "q"

-- 清理资源
drop table  quadtable;
drop type  quad;
drop type  complex;