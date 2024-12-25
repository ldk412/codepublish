--

-- @testpoint: 唯一索引名不支持以index和key作为名称

@conn PrimaryDbBmode;
--step1:创建表，并且包含以index/key为名的唯一索引;expect:成功
drop table if exists test_unique;
create table test_unique(f31 int, f32 varchar(20), constraint con_t_unique unique key using btree(f31));
drop table if exists test_unique;
create table test_unique(f31 int, f32 varchar(20), constraint con_t_unique unique index using btree(f31));

--step2:为表创建包含以index/key为名的唯一索引;expect:成功
drop table if exists test_unique;
create table test_unique(f31 int, f32 varchar(20));
alter table test_unique add constraint con_t_unique unique key using btree(f31);
drop table if exists test_unique;
create table test_unique(f31 int, f32 varchar(20));
alter table test_unique add constraint con_t_unique unique index using btree(f31);
drop table test_unique;