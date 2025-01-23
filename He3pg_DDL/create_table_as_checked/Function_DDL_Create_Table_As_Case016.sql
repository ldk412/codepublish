
-- @testpoint: create table as创建非临时表,指定on commit preserve rows,合理报错

--step1: 创建源表并插入数据 expect: 成功
drop table if exists t_create_table_as_029_01;
create table t_create_table_as_029_01(id int);
insert into t_create_table_as_029_01 values(generate_series(1,10));

--step2: create table as创建非临时表,指定on commit preserve rows expect: 合理报错
drop table if exists t_create_table_as_029_02;
create table t_create_table_as_029_02 on commit preserve rows as select * from t_create_table_as_029_01;

--step3: 清理环境 expect: 成功
drop table if exists t_create_table_as_029_01;