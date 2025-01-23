-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: package body定义的package名称与声明时的package名称不一致,合理报错

--step1:建表 expect:成功
drop table if exists t_package_0034;
create table if not exists t_package_0034(col1 int);

--step2:声明包规格 expect:成功
create or replace package p_test_0034 is
var1 int:=1;
var2 int:=2;
procedure p_package_0034();
end p_test_0034;
/

--step3:定义package body expect:合理报错
create or replace package body p_package_test1_0034 is
procedure p_package_0034()
is
begin
insert into t_package_0034 values(var1);
insert into t_package_0034 values(var2);
end;
begin
p_package_0034();
end p_package_test1_0034;
/

--step4:清理环境 expect:成功
drop table t_package_0034;
drop package p_test_0034;