-- @owner: @peilinqian
-- @date: 2023/2/18
-- @testpoint: 创建包名同义词，不同包体函数中引用同义词包内函数(含重载场景)正常

--step1：创建pkg_syn_0081_1同义词syn_syn_0081；expect：成功
create or replace synonym syn_syn_0081 for pkg_syn_0081_1;

--step2：创建包1，命名pkg_syn_0081_1；expect：成功
create or replace package pkg_syn_0081_1 is
function f1(col1 int) return int;
function f1(col1 text) return text;
end pkg_syn_0081_1;
/
create or replace package body pkg_syn_0081_1 is
function f1(col1 int) return int is
begin
return col1*2;
end;
function f1(col1 text) return text is
begin
return col1||'new';
end;
end pkg_syn_0081_1;
/

--step3：创建包2，包体中创建函数中引用同义词syn_syn_0081调用包1的函数；expect：成功
create or replace package pkg_syn_0081_2 is
type rec_type is record(c1 int, c2 text); 
function f1(col1 int,col2 text) return rec_type;
end pkg_syn_0081_2;
/
create or replace package body pkg_syn_0081_2 is
function f1(col1 int,col2 text) return rec_type is
r rec_type;
begin
r.c1 := pkg_syn_0081_1.f1(col1) * col1;
r.c2 := pkg_syn_0081_1.f1(col2||'test');
return r;
end;
end pkg_syn_0081_2;
/

--step4：调用pkg2的函数；expect：成功
call pkg_syn_0081_2.f1(5,3);

--step5：清理数据；expect：成功
drop package pkg_syn_0081_1;
drop package pkg_syn_0081_2;
drop synonym syn_syn_0081;