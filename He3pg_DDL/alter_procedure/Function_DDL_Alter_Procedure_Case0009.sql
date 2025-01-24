-- @owner: lvweijie
-- @testpoint: 创建包含参数的存储过程,修改所属模式不指定参数名称;成功

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0009(out var1 text)
LANGUAGE plpgsql
AS $$
DECLARE
BEGIN
    var1 := (SELECT 1 + 2);
END;
$$;
/

--step2:创建schema expect:成功
drop schema if exists s_alter_procedure_0009;
create schema s_alter_procedure_0009;

--step3:修改存储过程所在模式不指定参数名称 expect:成功
alter procedure p_alter_procedure_0009(out text) set schema s_alter_procedure_0009;

--step4:结合系统表pg_proc,pg_namespace查询存储过程所属schema expect:返回修改后的schema
select nspname from pg_namespace where oid =(select pronamespace from pg_proc where proname = 'p_alter_procedure_0009');

--step5:清理环境 expect:成功
drop schema s_alter_procedure_0009 cascade;