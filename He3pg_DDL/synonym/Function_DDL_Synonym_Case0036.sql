-- @owner: @peilinqian
-- @date: 2023/2/18
-- @testpoint: 创建包名同义词，不同包体存储过程引用同义词包内函数(含重载场景)正常

--step1：创建pkg_syn_0080_1同义词syn_syn_0080；expect：成功
create or replace synonym syn_syn_0080 for pkg_syn_0080_1;

--step2：创建包1，命名pkg_syn_0080_1；expect：成功
create or replace package pkg_syn_0080_1 is
function f1(col1 int) return int;
function f1(col1 text) return text;
end pkg_syn_0080_1;
/
create or replace package body pkg_syn_0080_1 is
function f1(col1 int) return int is
begin
return col1*2;
end;
function f1(col1 text) return text is
begin
return col1||'new';
end;
end pkg_syn_0080_1;
/

--step3：使用包1的同义词syn_syn_0080调用包1的函数；expect：成功
call syn_syn_0080.f1(1);
call syn_syn_0080.f1('test');

--step4：创建包2，包体中引用包1的同义词syn_syn_0080调用包1的函数；expect：成功
create or replace package pkg_syn_0080_2 is
procedure p2(col1 int,col2 out int,col3 out text);
end pkg_syn_0080_2;
/
create or replace package body pkg_syn_0080_2 is
procedure p2(col1 int,col2 out int,col3 out text) is
begin
col2 := pkg_syn_0080_1.f1(col1);
col3 := pkg_syn_0080_1.f1(col1||'_newtest');
raise info 'the number is %.',col2;
raise info 'the text is %.',col3;
end;
end pkg_syn_0080_2;
/

--step5：调用包2的存储过程；expect：成功
call pkg_syn_0080_2.p2(5,1,'');

--step6：清理数据；expect：成功
drop package pkg_syn_0080_1;
drop package pkg_syn_0080_2;
drop synonym syn_syn_0080;