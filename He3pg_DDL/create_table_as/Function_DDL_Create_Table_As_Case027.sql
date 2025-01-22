
-- @testpoint: create table as创建临时表,指定on commit preserve rows

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_027_01;
create table t_create_table_as_027_01(id int);
insert into t_create_table_as_027_01 values(generate_series(1,10));

--step2: create table as创建临时表,指定on commit preserve rows,查询临时表有数据 expect: 成功
drop table if exists t_create_table_as_027_02;
create local temp table t_create_table_as_027_02 on commit preserve rows as select * from t_create_table_as_027_01;
select * from t_create_table_as_027_02; 

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_027_01;
drop table if exists t_create_table_as_027_02;