
-- @testpoint: create table as 指定local创建本地临时表

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_003_01;
create table t_create_table_as_003_01(id int);
insert into t_create_table_as_003_01 values (1),(10);

--step2: create table as 指定local创建本地临时表 expect: 成功
drop table if exists t_create_table_as_003_02,t_create_table_as_003_03;
create local temp table t_create_table_as_003_02 as select * from t_create_table_as_003_01;
select * from t_create_table_as_003_02;
create local temporary table t_create_table_as_003_03 as select * from t_create_table_as_003_01;
select * from t_create_table_as_003_03;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_003_01;
drop table if exists t_create_table_as_003_02;
drop table if exists t_create_table_as_003_03;