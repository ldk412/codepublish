
-- @testpoint: create table as与prepare语句的结合,合理报错

--step1:建源表 expect:成功
drop table if exists t_create_table_as_050_01;
create table t_create_table_as_050_01(id int);
insert into t_create_table_as_050_01 values (generate_series(1,100));

--step2:创建prepare语句 expect:成功
prepare select_statement as select * from t_create_table_as_050_01;

--step3:执行create table as,execute执行语句作为填充语句 expect:合理报错
drop table if exists t_create_table_as_050_02;
create table t_create_table_as_050_02 as execute select_statement;

--step4:清理环境 expect:成功
drop table if exists t_create_table_as_050_01;