-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: 不声明直接定义存储过程,合理报错

--step1:定义包体 expect:合理报错
create or replace package body p_test_0021 is
procedure p_package_0021()
is
begin
drop table if exists t_package_0021;
create table t_package_0021(c_int int);
insert into t_package_0021 values(var1),(var2);
end;
end p_test_0021;
/