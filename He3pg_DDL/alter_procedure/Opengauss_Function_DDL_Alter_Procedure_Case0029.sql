-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 系统管理员修改存储过程输出无副作用

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0029()
is
var1 int:= 1;
var2 int:= 2;
begin
drop table if exists t_alter_procedure_0029;
create table t_alter_procedure_0029(c_int int);
insert into t_alter_procedure_0029 values(var1),(var2);
end;
/

--step2:修改存储过程输出无副作用 expect:成功
alter procedure p_alter_procedure_0029() leakproof;

--step3:查询系统表pg_proc中字段proleakproof,t为修改成功 expect:成功
select proleakproof from pg_proc where proname = 'p_alter_procedure_0029';

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0029;