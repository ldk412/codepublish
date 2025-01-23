
-- @testpoint: 源表为分区表,执行create table as

--step1: 创建分区表 expect: 成功
drop table if exists t_create_table_as_041_01;
create table t_create_table_as_041_01(id int) PARTITION BY RANGE (id);

--step2: create table as创建表 expect: 成功
drop table if exists t_create_table_as_041_02;
create table t_create_table_as_041_02 as select * from t_create_table_as_041_01;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_041_01;
drop table if exists t_create_table_as_041_02;