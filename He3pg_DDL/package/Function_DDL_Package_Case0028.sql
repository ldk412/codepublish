-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: 外部调用包内私有存储过程,合理报错

--step1:声明package expect:成功
create or replace package p_test_0028 is
var1 int:=1;
var2 int:=2;
procedure p_package_0028();
end p_test_0028;
/

--step2:定义包体 expect:成功
create or replace package body p_test_0028 is
procedure p_package_0028()
is
begin
drop table if exists t_package_0028;
create table t_package_0028(c_int int);
insert into t_package_0028 values(var1),(var2);
end;
procedure p_package_0028()
is
var int;
begin
    var := (select 1 + 2);
    raise info 'var:%',var;
end;
end p_test_0028;
/

--step3:外部调用私有存储过程p_package_0028 expect:合理报错
call p_test_0028.p_package_0028();

--step4:清理环境 expect:成功
drop package p_test_0028;