
--  @testpoint: 给表、视图创建注释，区分表名视图名的大小写
-- @owner: yuchen

drop view if exists VIEW_3;
drop table if exists FALSE_3;
create table FALSE_3(A INT,b int);
create or replace view VIEW_3 as select * from FALSE_3;

--expect:成功
comment on table FALSE_3 IS 'WMS';
comment on table false_3 is 'wms';
comment on view VIEW_3 IS 'WMS';
comment on view view_3 is 'wms';

drop view if exists VIEW_3;
drop table if exists FALSE_3;
