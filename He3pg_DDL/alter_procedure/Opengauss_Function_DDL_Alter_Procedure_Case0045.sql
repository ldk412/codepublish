-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为volatile后存储过程中建删表

--step1:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0045()
is
begin
drop table if exists t_alter_procedure_0045;
create table t_alter_procedure_0045(c_int int);
end;
/

--step2:修改存储稳定性为stable expect:成功
alter procedure p_alter_procedure_0045() volatile;

--step3:调用存储过程 expect:成功
call p_alter_procedure_0045();

--step4:查询表数据判断表是否存在 expect:表存在
select * from t_alter_procedure_0045;

--step5:清理环境 expect:成功
drop procedure p_alter_procedure_0045;
drop table t_alter_procedure_0045;