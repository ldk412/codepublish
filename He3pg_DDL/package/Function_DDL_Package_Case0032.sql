-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: 创建package,使用初始化语句

--step1:建表 expect:成功
drop table if exists t_package_0032;
create table if not exists t_package_0032(col1 int);

--step2:声明包规格 expect:成功
create or replace package p_test_0032 is
var1 int:=1;
var2 int:=2;
procedure p_package_0032();
end p_test_0032;
/

--step3:定义package body expect:成功
create or replace package body p_test_0032 is
procedure p_package_0032()
is
begin
insert into t_package_0032 values(var1);
insert into t_package_0032 values(var2);
end;
begin
p_package_0032();
end p_test_0032;
/

--step4:调用package中存储过程 expect:成功
call p_test_0032.p_package_0032();

--step5查询表t_package_0032数据 expect:返回package中存储过程执行结果
select * from t_package_0032;

--step6:清理环境 expect:成功
drop table t_package_0032;
drop package p_test_0032;