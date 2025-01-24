-- @owner: lvweijie
-- @testpoint: 修改存储过程所在模式，成功

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0007()
language plpgsql
as $$
declare
    var1 int := 1;
    var2 int := 2;
begin
    drop table if exists p_alter_procedure_0007;
    create table p_alter_procedure_0007(c_int int);
    insert into p_alter_procedure_0007 values(var1),(var2);
end;
$$;

--step2:创建schema expect:成功
drop schema if exists s_alter_procedure_0007;
create schema s_alter_procedure_0007;

--step3:修改存储过程所在模式 expect:成功
alter procedure p_alter_procedure_0007() set schema s_alter_procedure_0007;

--step4:结合系统表pg_proc,pg_namespace查询存储过程所属schema expect:返回修改后的schema
select nspname from pg_namespace where oid =(select pronamespace from pg_proc where proname = 'p_alter_procedure_0007');

--step5:清理环境 expect:成功
drop schema s_alter_procedure_0007 cascade;