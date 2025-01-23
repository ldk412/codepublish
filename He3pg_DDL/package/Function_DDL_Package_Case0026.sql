-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: 声明的存储过程包体中不定义,合理报错

--step1:声明包规格 expect:成功
create or replace package p_test_0026 is
procedure p_package_0026();
end p_test_0026;
/

--step2:定义包体,不使用声明的存储过程 expect:合理报错
create or replace package body p_test_0026 is
procedure p_package_test1_0026()
is
begin
drop table if exists t_package_0026;
create table t_package_0026(c_int int);
insert into t_package_0026 values(var1),(var2);
end;
end p_test_0026;
/

--step3:清理环境 expect:成功
drop package p_test_0026;