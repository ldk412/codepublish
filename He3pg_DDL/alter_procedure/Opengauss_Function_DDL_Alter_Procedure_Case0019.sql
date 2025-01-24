-- @owner: opentestcase004
-- @date: 2022-05-10
-- @testpoint: 系统管理员修改存储过程所有者,当前用户不是新所有者角色的成员

--step1:创建用户 expect:成功
drop user if exists u_alter_procedure_0019 cascade;
create user u_alter_procedure_0019 with password 'test@123';

--step2:创建procedure expect:成功
create or replace procedure p_alter_procedure_0019()
is
var1 int:= 1;
var2 int:= 2;
begin
drop table if exists t_alter_procedure_0019;
create table t_alter_procedure_0019(c_int int);
insert into t_alter_procedure_0019 values(var1),(var2);
end;
/

--step3:修改procedure的所有者为新建用户 expect:成功
alter procedure p_alter_procedure_0019() owner to u_alter_procedure_0019;

--step4:联合系统表pg_proc,pg_user查询procedure的所有者
select usename from pg_user where usesysid = (select proowner from pg_proc where proname = 'p_alter_procedure_0019');

--step5:清理环境 expect:成功
drop user u_alter_procedure_0019 cascade;