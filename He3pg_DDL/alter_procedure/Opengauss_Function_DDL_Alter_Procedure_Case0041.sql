-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为stable后存储过程中进行基于参数的运算

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0041(var1 int,out var2 int)
is
begin
    var2 := (select 1+var1);
end;
/

--step2:修改存储稳定性为stable expect:成功
alter procedure p_alter_procedure_0041(in var1 int,out var2 int) stable;

--step3:使用不同参数调用存储过程 expect:成功
call p_alter_procedure_0041(20,null);
call p_alter_procedure_0041(50,null);

--step4:使用同一参数调用存储过程 expect:成功
call p_alter_procedure_0041(20,null);
call p_alter_procedure_0041(20,null);

--step5:清理环境 expect:成功
drop procedure p_alter_procedure_0041;