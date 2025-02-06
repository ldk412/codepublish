--@owner:huangwei
-- @testpoint: 分区,带模式名删除表指定CASCADE | RESTRICT,存在依赖对象时RESTRICT合理报错


drop table if exists test9;
drop schema if exists test;
drop view if exists winners;

create schema test;
create table test.test9(col_4 date not null)
partition by range (col_4);
CREATE TABLE test9_p1 PARTITION OF test.test9
    FOR VALUES FROM (MINVALUE) TO ('2020-05-01');

create index on test.test9(col_4);
create view winners as select col_4 from test.test9;

--expect:合理报错;ERROR: cannot drop table test.test9 because other objects depend on it
drop table test.test9 restrict;
drop table test.test9 cascade;
drop schema test;