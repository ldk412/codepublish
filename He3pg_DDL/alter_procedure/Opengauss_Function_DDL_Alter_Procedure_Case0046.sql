-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为volatile后存储过程中修改表数据

--step1:建表并插入数据 expect:成功
drop table if exists t_alter_procedure_0046;
create table t_alter_procedure_0046(c_int int,c_text text);
insert into t_alter_procedure_0046 values (10,'test1'),(15,'test2'),(20,'test3');

--step2:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0046()
is
begin
update t_alter_procedure_0046 set c_text = 'update_test3' where c_int = 20;
end;
/

--step3:修改存储稳定性为volatile expect:成功
alter procedure p_alter_procedure_0046() volatile;

--step4:调用存储过程 expect:成功
call p_alter_procedure_0046();

--step5:查询表数据 expect:成功
select c_text from t_alter_procedure_0046 where c_int = 20;

--step6:清理环境 expect:成功
drop procedure p_alter_procedure_0046;
drop table t_alter_procedure_0046;