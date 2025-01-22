-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: 声明的函数包中不定义,合理报错

--step1:建表并插入数据 expect:成功
drop table if exists t_package_0022;
create table t_package_0022(num int);
insert into t_package_0022 values(1);

--step2:声明包规格 expect:成功
create or replace package p_test_0022 is
function f_package_0022 return integer ;
end p_test_0022;
/

--step3:定义包体 expect:合理报错
create or replace package body p_test_0022 is
function f_function_test1_0022 return int is
declare
	v_sql_statement int;
begin
    v_sql_statement := (select num from t_package_0022);
	return v_sql_statement;
end;
end p_test_0022;
/

--step4:清理环境 expect:成功
drop package p_test_0022;