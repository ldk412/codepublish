
--  @testpoint: 删除索引验证索引的大小写
-- @owner: yuchen
drop table if exists false_2 cascade;
create table false_2(a int,b int);

create index wms ON false_2(B);

create index yy on FALSE_2(a);

--expect:成功
drop index  WMS;
--expect:失败
drop index wms;
--expect:成功
drop index yy;
--expect:失败
drop index YY;
drop table false_2 cascade;
