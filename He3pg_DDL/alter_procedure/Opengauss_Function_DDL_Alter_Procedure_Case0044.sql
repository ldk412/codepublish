-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为volatile后存储过程中调用随机函数

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0044(out var1 timestamp)
is
begin
    var1 := (select timeofday());
end;
/

--step2:修改存储稳定性为volatile expect:成功
alter procedure p_alter_procedure_0044(out var1 timestamp) volatile;

--step3:调用存储过程 expect:成功
call p_alter_procedure_0044(null);

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0044;