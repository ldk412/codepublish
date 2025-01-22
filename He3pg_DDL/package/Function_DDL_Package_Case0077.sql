-- @owner: opentestcase024
-- @date: 2023-2-25
-- @testpoint: 包内数组类型定义及使用，功能正常

--step1：创建含字符数组数据类型包；expect：创建成功
create or replace package pkg_ddl_package_0077 is
type tp_varray is varray(1) of char%type;
varray1 tp_varray;
function test1(col1 in int, col2 in int) return tp_varray;
end pkg_ddl_package_0077 ;
/
create or replace package body pkg_ddl_package_0077 is
function test1(col1 in int, col2 in int) return tp_varray
is
begin
varray1 :='{'||col1||','||col2||'}';
return varray1;
end;
end pkg_ddl_package_0077;
/

--step2：调用包函数，返回数组；expect：调用正常
select * from pkg_ddl_package_0077.test1(11,21);

--step3：创建含日期数组数据类型包；expect：创建成功
create or replace package pkg_ddl_package_0077 is
type tp_varray is varray(1) of date%type;
varray1 tp_varray;
function test1(col1 in date, col2 in date) return tp_varray;
end pkg_ddl_package_0077 ;
/
create or replace package body pkg_ddl_package_0077 is
function test1(col1 in date, col2 in date) return tp_varray
is
begin
varray1 :='{'||col1||','||col2||'}';
return varray1;
end;
end pkg_ddl_package_0077;
/

--step4：调用包函数，返回数组；expect：调用正常
select * from pkg_ddl_package_0077.test1('2021-12-1','2021-12-2');

--step5：清理包；expect：成功
drop package pkg_ddl_package_0077;
