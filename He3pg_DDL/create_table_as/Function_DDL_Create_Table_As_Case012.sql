
-- @testpoint: create table as 创建表指定 fillfactor

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_012_01;
create table t_create_table_as_012_01(id int);

--step2: create table as 创建表指定 fillfactor expect: 成功
drop table if exists t_create_table_as_012_02;
create table t_create_table_as_012_02 with (fillfactor=10) as select * from t_create_table_as_012_01;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_012_01;
drop table if exists t_create_table_as_012_02;