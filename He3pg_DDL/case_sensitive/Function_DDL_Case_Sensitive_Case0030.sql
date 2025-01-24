
--  @testpoint: --查看视图where条件区分大小写
-- @owner: yuchen

drop table if exists false_2 cascade;
create table false_2 (A int,f int);

drop view if exists VIEW_2 cascade;
create view VIEW_2 as select * from false_2;
create or replace view VIEW_3 as select * from false_2;
insert into false_2 values (null,null);

--expect:失败
select * from view_3,VIEW_2 where VIEW_2.B is null;

--expect:成功
select * from view_3,VIEW_2 where view_2.a is null;
select * from view_3,VIEW_2 where VIEW_2.a is null;
select * from view_3 where F=1;

drop table if exists false_2 cascade;
drop view if exists view_2;
drop view if exists view_3;
