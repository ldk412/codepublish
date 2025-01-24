
--  @testpoint: --查看视图字段区分大小写
-- @owner: yuchen

drop table if exists false_3 cascade;
create table false_3 (A int,f int);

drop view if exists view_3;
create or replace view view_3 as select * from false_3;

--expect:成功
insert into false_3 values (0,1);
select * from view_3;
select a from view_3;
select A from view_3;
select f from view_3;
select F from view_3;

drop table if exists false_3 cascade;
drop view if exists view_3;
