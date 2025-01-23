
-- @testpoint: 源表为临时表,执行create table as

--step1: 创建临时表并插入数据 expect: 成功
drop table if exists t_create_table_as_044_01;
create temp table t_create_table_as_044_01(id int);
insert into t_create_table_as_044_01 values(generate_series(1,10));

--step2: create table as创建表 expect: 成功
drop table if exists t_create_table_as_044_02;
create table t_create_table_as_044_02 as select * from t_create_table_as_044_01;

--step3: 查询表数据
select * from t_create_table_as_044_02;

--step4: 清理环境
drop table if exists t_create_table_as_044_01;
drop table if exists t_create_table_as_044_02;