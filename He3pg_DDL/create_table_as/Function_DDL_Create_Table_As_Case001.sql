
-- @testpoint: create table as 创建非日志表

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_001_01;
create table t_create_table_as_001_01(id int);
insert into t_create_table_as_001_01 values (1),(10);

--step2: create table as 创建非日志表 expect: 成功
drop table if exists t_create_table_as_001_02;
create unlogged  table t_create_table_as_001_02 as select * from t_create_table_as_001_01;
select * from t_create_table_as_001_02;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_001_01;
drop table if exists t_create_table_as_001_02;