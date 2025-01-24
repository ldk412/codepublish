-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 为存储过程估计一个负数执行成本,合理报错

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0037()
is
var1 int:= 1;
var2 int:= 2;
begin
drop table if exists t_alter_procedure_0037;
create table t_alter_procedure_0037(c_int int);
end;
/

--step2:为存储过程估计一个负数执行成本 expect:合理报错
alter procedure p_alter_procedure_0037() cost -4;

--step3::清理环境 expect:成功
drop procedure p_alter_procedure_0037;