-- @owner: opentestcase004
-- @date: 2022-06-13
-- @testpoint: 删除package body后查询并调用package,合理报错

--step1:声明包规格 expect:成功
create or replace package p_test_0059 is
var1 int:=1;
var2 int:=2;
procedure p_package_0059();
end p_test_0059;
/

--step2:定义包体 expect:成功
create or replace package body p_test_0059 is
procedure p_package_0059()
is
begin
drop table if exists t_package_0059;
create table t_package_0059(c_int int);
insert into t_package_0059 values(var1),(var2);
end;
end p_test_0059;
/

--step3:删除package body expect:成功
drop package body p_test_0059;

--step4:查询表gs_package expect:返回p_test_0059
select pkgname from gs_package;

--step5:调用package expect:合理报错
call p_test_0059.p_package_0059();

--step6:清理环境 expect:成功
drop package p_test_0059;