
-- @testpoint: create table as 新表字段名和源表字段名一致

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_010_01;
create table t_create_table_as_010_01(id int);
insert into t_create_table_as_010_01 values (1),(10);

--step2: create table as 新表字段名和源表字段名一致 expect: 成功
drop table if exists t_create_table_as_010_02;
create table t_create_table_as_010_02(id) as select * from t_create_table_as_010_01;
select * from t_create_table_as_010_02;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_010_01;
drop table if exists t_create_table_as_010_02;