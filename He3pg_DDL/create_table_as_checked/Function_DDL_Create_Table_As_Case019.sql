
-- @testpoint: create table as 创建表不指定with [no] data

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_036_01;
create table t_create_table_as_036_01(id int);
insert into t_create_table_as_036_01 values(1),(10);

--step2: create table as 创建表指定不with [no] data expect: 成功,查询有数据
drop table if exists t_create_table_as_036_02;
create table t_create_table_as_036_02 as select * from t_create_table_as_036_01;
select * from  t_create_table_as_036_02;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_036_01;
drop table if exists t_create_table_as_036_02;