-- @owner: opentestcase004
-- @date: 2022-04-27
-- @testpoint: 修改package新所属者为不存在用户,合理报错

--step1:声明package expect:成功
create or replace package p_test_0050 is
var1 int:=1;
procedure p_package_0050();
end p_test_0050;
/

--step2:定义package body expect:成功
create or replace package body p_test_0050 is
procedure p_package_0050()
is
begin
drop table if exists t_package_0050;
create table t_package_0050(c_int int);
insert into t_package_0050 values(var1);
end;
end p_test_0050;
/

--step3:alter修改package的所属者为用户2 expect:合理报错
alter package p_test_0050 owner to u_user_test_0050;

--step4:清理环境 expect:成功
drop package p_test_0050;
