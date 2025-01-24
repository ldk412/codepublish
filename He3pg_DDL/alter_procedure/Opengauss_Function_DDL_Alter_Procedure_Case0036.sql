-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 为存储过程估计一个执行成本

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0036()
is
var1 int:= 1;
var2 int:= 2;
begin
drop table if exists t_alter_procedure_0036;
create table t_alter_procedure_0036(c_int int);
end;
/

--step2:为存储过程估计一个执行成本 expect:成功
alter procedure p_alter_procedure_0036() cost 4;

--step3:查询系统表pg_proc中的procost字段 expect:成功
select procost from pg_proc where proname = 'p_alter_procedure_0036';

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0036;