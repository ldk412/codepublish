-- @owner: opentestcase004
-- @date: 2022-04-27
-- @testpoint: 删除package后查询package

--step1:声明包规格 expect:成功
create or replace package p_test_0058 is
var1 int:=1;
var2 int:=2;
procedure p_package_0058();
end p_test_0058;
/

--step2:定义包体 expect:成功
create  or replace package body p_test_0058 is
procedure p_package_0058()
is
begin
drop table if exists t_package_0058;
create table t_package_0058(c_int int);
insert into t_package_0058 values(var1),(var2);
end;
end p_test_0058;
/

--step3:删除package expect:成功
drop package p_test_0058;

--step4:查询表gs_package expect:返回为空
select oid from gs_package where pkgname = 'p_test_0058';