-- @owner: lvweijie
-- @testpoint: 修改存储过程名称

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0001()
language plpgsql
as $$
declare
    var1 int := 1;
    var2 int := 2;
begin
    drop table if exists t_alter_procedure_0001;
    create table t_alter_procedure_0001(c_int int);
    insert into t_alter_procedure_0001 values(var1),(var2);
end;
$$;

--step2:修改存储过程名称 expect:成功
alter procedure p_alter_procedure_0001() rename to p_alter_procedure_0001_01;

--step3:查询系统表pg_proc中存储过程名称 expect:返回修改后存储过程名称
select proname from pg_proc where pronamespace = (select oid from pg_namespace where nspname = 'public');

--step4:清理环境 expect:成功
drop procedure p_alter_procedure_0001_01;