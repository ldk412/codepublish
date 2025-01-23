
--  @testpoint: --WITH语句验证临时表名大小写
-- @owner: yuchen

drop table if exists wms cascade;
create table wms(A int,b char(10));

--expect:成功
with
cf as (select * from wms)
select * from CF;
with
cf as (select * from wms),
cd as (select * from CF)
select * from cd;

drop table if exists wms cascade;
