-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为immutable后存储过程中进行参数的简单运算

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0038(out var1 int)
is
begin
    var1 := (select 1+3);
end;
/

--step2:修改存储稳定性为immutable expect:成功
alter procedure p_alter_procedure_0038(out var1 int) immutable;

--step3:调用存储过程 expect:成功
call p_alter_procedure_0038(null);

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0038;