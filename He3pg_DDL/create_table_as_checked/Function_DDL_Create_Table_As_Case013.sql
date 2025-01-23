
-- @testpoint: create table as默认创建行存表

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_013_01;
create table t_create_table_as_013_01(id int);

--step2: create table as 指定orientation=row创建行存表 expect: 成功
drop table if exists t_create_table_as_013_02;
create table t_create_table_as_013_02 as select * from t_create_table_as_013_01;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_013_01;
drop table if exists t_create_table_as_013_02;