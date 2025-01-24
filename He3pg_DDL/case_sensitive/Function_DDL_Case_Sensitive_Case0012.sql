
--  @testpoint: 子查询验证字段名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));
drop table if exists wms cascade;
create table wms(A int,b char(10));

--expect:成功
select * from false_1 where b in (select b from wms);
select * from false_1 where B in (select b from wms);
select * from false_1 where b in (select B from wms);
select * from false_1 where b in (select B from WMS);

drop table if exists wms cascade;
drop table if EXISTS false_1 CASCADE;
