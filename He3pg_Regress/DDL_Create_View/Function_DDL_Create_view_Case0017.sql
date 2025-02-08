-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
--

create table tt14t (f1 text, f2 text, f3 text, f4 text);
insert into tt14t values('foo', 'bar', 'baz', '42');

alter table tt14t drop column f2;

create function tt14f() returns setof tt14t as
$$
declare
    rec1 record;
begin
    for rec1 in select * from tt14t
    loop
        return next rec1;
    end loop;
end;
$$
language plpgsql;

create view tt14v as select t.* from tt14f() t;

select pg_get_viewdef('tt14v', true);
select * from tt14v;

begin;

-- 这或许应该被拒绝，但它没有：
alter table tt14t drop column f3;

-- f3 仍在视图中 ...
select pg_get_viewdef('tt14v', true);
-- 但在执行时会失败
select f1, f4 from tt14v;
select * from tt14v;

rollback;

begin;

-- 这或许应该被拒绝，但它没有：
alter table tt14t alter column f4 type integer using f4::integer;

-- f4 仍在视图中 ...
select pg_get_viewdef('tt14v', true);
-- 但在执行时会失败
select f1, f3 from tt14v;
select * from tt14v;

rollback;