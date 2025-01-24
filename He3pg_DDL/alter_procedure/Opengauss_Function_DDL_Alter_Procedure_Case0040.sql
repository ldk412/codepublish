-- @owner: opentestcase004
-- @date: 2022-05-11
-- @testpoint: 修改存储稳定性为immutable后存储过程中修改表数据,合理报错
-- @modified by opentestcase004:研发代码变更,报错信息位置变化,优化期望适配新代码

--step1:建表并插入数据 expect:成功
drop table if exists t_alter_procedure_0040;
create table t_alter_procedure_0040(c_int int,c_text text);
insert into t_alter_procedure_0040 values (10,'test1'),(15,'test2'),(20,'test3');

--step2:创建存储过程 expect:成功
create or replace procedure p_alter_procedure_0040()
is
begin
update t_alter_procedure_0040 set c_text = 'update_test3' where c_int = 20;
end;
/

--step3:修改存储稳定性为immutable expect:成功
alter procedure p_alter_procedure_0040() immutable;

--step4:调用存储过程 expect:合理报错
call p_alter_procedure_0040();

--step5:清理环境 expect:成功
drop procedure p_alter_procedure_0040;
drop table t_alter_procedure_0040;