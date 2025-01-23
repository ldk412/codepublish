
--  @testpoint: 给表、视图的列创建注释，区分表名视图名，以及列名的大小写
-- @owner: yuchen

drop view if exists VIEW_3;
drop table if exists FALSE_3;
create table FALSE_3(A INT,f int);
create or replace view VIEW_3 as select * from FALSE_3;

--expect:成功
comment on column false_3.A IS 'WMS';
comment on column false_3.a IS 'WMS';
comment on column false_3.f IS 'WMS';
comment on column false_3.F IS 'WMS';
comment on column FALSE_3.a IS 'WMS';
comment on column VIEW_3.a IS 'WMS';
comment on column view_3.F IS 'WMS';
comment on column view_3.f IS 'WMS';

drop view if exists VIEW_3;
drop table if exists FALSE_3;
