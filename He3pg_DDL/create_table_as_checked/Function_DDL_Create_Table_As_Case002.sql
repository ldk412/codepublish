
-- @testpoint: create table as 指定global创建全局临时表

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_002_01;
create table t_create_table_as_002_01(id int);
insert into t_create_table_as_002_01 values (1),(10);

--step2: create table as 指定global创建全局临时表 expect: 成功
drop table if exists t_create_table_as_002_02,t_create_table_as_002_03;
create global temp table t_create_table_as_002_02 as select * from t_create_table_as_002_01;
select * from t_create_table_as_002_02;
create global temporary table t_create_table_as_002_03 as select * from t_create_table_as_002_01;
select * from t_create_table_as_002_03;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_002_01;
drop table if exists t_create_table_as_002_02;
drop table if exists t_create_table_as_002_03;