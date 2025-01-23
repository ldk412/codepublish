
--  @testpoint: --别名验证字段名大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));
drop table if exists wms cascade;
create table wms(A int,b char(10));

--expect:成功
select * from false_1 a where A.a in (select a from wms);

drop table if exists wms cascade;
drop table if EXISTS false_1 CASCADE;
