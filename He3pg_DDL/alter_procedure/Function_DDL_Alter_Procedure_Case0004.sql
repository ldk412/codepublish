-- @owner: lvweijie
-- @testpoint: 创建包含参数的存储过程,修改名称不指定参数出入参标识,合理报错

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0004(out var1 text)
LANGUAGE plpgsql
AS $$
DECLARE
BEGIN
    var1 := (SELECT 1 + 2);
END;
$$;
/

--step2:修改存储过程名称不指定参数出入参标识 expect:合理报错
alter procedure p_alter_procedure_0004(var1 text) rename to p_alter_procedure_0004_01;

--step3:清理环境 expect:成功
drop procedure p_alter_procedure_0004;