-- @owner: opentestcase004
-- @date: 2023-04-26
-- @testpoint: 修改涉及对临时表相关操作的存储过程名称

--step1:建临时表 expect:成功
drop table if exists t_alter_procedure_0052;
create temporary table t_alter_procedure_0052(c_int int);

--step2:建存储过程 expect:成功
create or replace procedure p_alter_procedure_0052() is
begin
insert into t_alter_procedure_0052 values(10);
end;
/

--step3:调用存储过程,查询表数据 expect:成功
call p_alter_procedure_0052();
select * from t_alter_procedure_0052;

--step4:修改存储过程名称 expect:成功
alter procedure p_alter_procedure_0052() rename to p_alter_procedure_0052_01;

--step5:清理环境 expect:成功
drop table t_alter_procedure_0052;
drop procedure p_alter_procedure_0052_01;