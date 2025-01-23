
--  @testpoint: 创建索引，验证表名字段名
-- @owner: yuchen

drop table if exists false_2 cascade;
create table false_2(a int,b int);

--expect:成功
create index yy on FALSE_2(a);
--expect:失败
create index YY on false_2(B);

drop table if exists false_2 cascade;
