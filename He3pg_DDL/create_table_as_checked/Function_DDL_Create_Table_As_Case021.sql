
-- @testpoint: 源表为行存表,执行create table as

--step1: 创建行存源表 expect: 成功
drop table if exists t_create_table_as_038_01;
create table t_create_table_as_038_01(id int);

--step2: create table as创建表 expect: 成功
drop table if exists t_create_table_as_038_02;
create table t_create_table_as_038_02 as select * from t_create_table_as_038_01;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_038_01;
drop table if exists t_create_table_as_038_02;