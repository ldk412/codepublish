-- @owner: opentestcase004
-- @date: 2022-05-12
-- @testpoint: 创建含参数存储过程,分别在使用参数called on null input修改存储过程以及不使用参数CALLED ON NULL INPUT修改存储过程情况下省略参数进行调用,均成功

--step1:创建存储过程1 expect:成功
create  or replace procedure p_alter_procedure_0053_01(var int)
is
begin
drop table if exists t_alter_procedure_0053;
create table t_alter_procedure_0053(c_int int);
insert into t_alter_procedure_0053 values(var),(2);
end;
/

--step2:创建存储过程2 expect:成功
create  or replace procedure p_alter_procedure_0053_02(var text)
is
begin
drop table if exists t_alter_procedure_0053;
create table t_alter_procedure_0053(c_text text);
insert into t_alter_procedure_0053 values(var),('test');
end;
/

--step3:使用参数called on null input修改存储过程1 expect:成功
alter procedure p_alter_procedure_0053_01(var in int) called on null input;

--step4:调用存储过程1 expect:成功
call p_alter_procedure_0053_01(null);

--step5:查询表数据 expect:返回执行结果含2和null
select * from t_alter_procedure_0053;

--step6:调用存储过程2 expect:成功
call p_alter_procedure_0053_02(null);

--step7:查询表数据 expect:返回执行结果含test和null
select * from t_alter_procedure_0053;

--step8:清理环境 expect:成功
drop table t_alter_procedure_0053;
drop procedure p_alter_procedure_0053_01;
drop procedure p_alter_procedure_0053_02;