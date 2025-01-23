-- @owner: opentestcase004
-- @date: 2022-04-26
-- @testpoint: 外部调用包私有函数,合理报错
-- @modified by opentestcase016 at 2023/05/04 代码变更优化用例期望值

--step1:建表并插入数据 expect:成功
drop table if exists t_package_0025;
create table t_package_0025(name varchar(10));
insert into t_package_0025 values('test'),('tom'),('john'),('kitty');

--step2:声明包规格 expect:成功
create or replace package p_test_0025 is
function f_package_0025() return varchar;
end p_test_0025;
/

--step3:定义包体 expect:成功
create or replace package body p_test_0025 is
function f_package_0025() return varchar is
declare
	v_sql_statement varchar(20);
begin
    v_sql_statement := (select name from t_package_0025 where core = 100);
	return v_sql_statement;
end;
function f_package_0025() return varchar is
declare
	col_text varchar(20);
begin
    col_text := (select f_package_0025());
	return col_text;
end;
end p_test_0025;
/

--step4:创建存储过程,调用包内函数 expect:成功
create or replace procedure p_package_0025 (out var1 varchar(20))
is
begin
	var1 := (select p_test_0025.f_package_0025());
end;
/

--step5:调用存储过程 expect:合理报错
call p_package_0025(null) ;

--step6:清理环境 expect:成功
drop package p_test_0025;
drop procedure p_package_0025;