-- @owner: lvweijie
-- @testpoint: 创建包含参数的存储过程,修改所属模式不指定参数出入参标识,合理报错

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0010(out var1 text)
LANGUAGE plpgsql
AS $$
DECLARE
BEGIN
    var1 := (SELECT 1 + 2);
END;
$$;
/

--step2:创建schema expect:成功
drop schema if exists s_alter_procedure_0010;
create schema s_alter_procedure_0010;

--step3:修改存储过程所在模式不指定参数出入参标识 expect:合理报错
alter procedure p_alter_procedure_0010(var1 text) set schema s_alter_procedure_0010;

--step4:清理环境 expect:成功
drop schema s_alter_procedure_0010 cascade;
drop procedure p_alter_procedure_0010;