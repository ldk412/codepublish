-- @owner: lvweijie
-- @testpoint: 创建包含参数的存储过程,修改名称不指定参数名称,成功

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0003(out var1 text)
LANGUAGE plpgsql
AS $$
DECLARE
BEGIN
    var1 := (SELECT 1 + 2);
END;
$$;
/

--step2:修改存储过程名称不指定参数名称 expect:成功
alter procedure p_alter_procedure_0003(out text) rename to p_alter_procedure_0003_01;

--step3:查询系统表pg_proc中存储过程名称 expect:成功
select proname from pg_proc where pronamespace = (select oid from pg_namespace where nspname = 'public');

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0003_01;