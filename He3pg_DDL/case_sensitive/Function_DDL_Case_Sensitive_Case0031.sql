
--  @testpoint: --查看视图时子查询区分大小写
-- @owner: yuchen

drop table if exists false_2 cascade;
create table false_2 (A int,f int);
drop view if exists VIEW_2 cascade;

create view VIEW_2 as select * from false_2;
create view VIEW_3 as select * from false_2;
insert into false_2 values(1,1);

--expect:成功
select * from view_3 where f in (select A from view_2);
select * from view_3 where f in (select F from view_2);
select * from view_3 where f in (select f from view_2);

drop table if exists false_3 cascade;
drop view if exists view_3;
