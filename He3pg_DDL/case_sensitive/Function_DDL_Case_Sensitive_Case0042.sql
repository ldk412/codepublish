
--  @testpoint: 创建索引，验证索引名大小写敏感
-- @owner: yuchen

drop table if exists false_2 cascade;
create table false_2(a int,b int);

--expect:成功
create index ee on false_2(a);
--expect:失败
create index EE on false_2(A);
--expect:成功
create index wms ON false_2(B);
--expect:失败
create index wms ON false_2(b);

drop table if exists false_2 cascade;
