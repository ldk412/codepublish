-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为immutable后存储过程中建删表,合理报错
-- @modified by opentestcase004:研发代码变更,报错信息位置变化,优化期望适配新代码

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0039()
is
begin
drop table if exists t_alter_procedure_0039;
create table t_alter_procedure_0039(c_int int);
end;
/

--step2:修改存储稳定性为immutable expect:成功
alter procedure p_alter_procedure_0039() immutable;

--step3:调用存储过程 expect:合理报错
call p_alter_procedure_0039();

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0039;