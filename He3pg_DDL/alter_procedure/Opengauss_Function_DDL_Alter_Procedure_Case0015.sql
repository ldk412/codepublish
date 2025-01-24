-- @owner: opentestcase004
-- @date: 2022-05-10
-- @testpoint: 系统管理员修改procedure所属模式为public

--step1:创建schema expect:成功
drop schema if exists s_alter_procedure_0015;
create schema s_alter_procedure_0015;

--step2:切换至新建schema,创建procedure expect:成功
set current_schema = s_alter_procedure_0015;
create or replace procedure p_alter_procedure_0015()
is
var1 int:= 1;
var2 int:= 2;
begin
drop table if exists t_alter_procedure_0015;
create table t_alter_procedure_0015(c_int int);
insert into t_alter_procedure_0015 values(var1),(var2);
end;
/

--step3:系统管理员修改procedure的所属模式为public expect:成功
alter procedure p_alter_procedure_0015() set schema public;

--step4:结合系统表pg_proc,pg_namespace查询存储过程所属schema expect:返回public
select nspname from pg_namespace where oid =(select pronamespace from pg_proc where proname = 'p_alter_procedure_0015');

--step5:清理环境 expect:成功
set current_schema = public;
drop procedure p_alter_procedure_0015;
drop schema s_alter_procedure_0015 cascade;