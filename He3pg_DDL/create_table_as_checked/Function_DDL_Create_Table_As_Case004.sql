
-- @testpoint: create table as指定temp开头的schema创建临时表

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_004_01;
create table t_create_table_as_004_01(id int);
insert into t_create_table_as_004_01 values (1),(10);

--step2: 创建以temp开头的schema expect: 成功
drop schema if exists temp_test cascade;
create schema temp_test;

--step3: create table as指定temp开头的schema创建临时表,查询pg_class字段relpersistence,t代表普通临时表 expect: 成功
drop table if exists temp_test.t_create_table_as_004_02;
create table temp_test.t_create_table_as_004_02 as select * from t_create_table_as_004_01;
select relpersistence from pg_class where relname='t_create_table_as_004_02';
select * from temp_test.t_create_table_as_004_02;

--step4: 清理环境 expect: 成功
drop table if exists t_create_table_as_004_01;
drop schema if exists temp_test cascade;