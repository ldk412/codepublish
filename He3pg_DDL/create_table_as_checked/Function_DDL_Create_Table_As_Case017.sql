
-- @testpoint: create table as 创建表指定with no data

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_035_01;
create table t_create_table_as_035_01(id int);
insert into t_create_table_as_035_01 values(1),(10);

--step2: create table as 创建表指定with no data expect: 成功,查询数据为空
drop table if exists t_create_table_as_035_02;
create table t_create_table_as_035_02 as select * from t_create_table_as_035_01 with no data;
select * from  t_create_table_as_035_02;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_035_01;
drop table if exists t_create_table_as_035_02;