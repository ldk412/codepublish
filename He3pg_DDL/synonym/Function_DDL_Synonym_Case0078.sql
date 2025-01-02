-- @owner: @peilinqian
-- @date: 2023/2/18
-- @testpoint: 创建包名同义词，使用同义词调用包内存储过程(包括重载场景)、函数正常，引用变量合理报错
-- @modified by @kyeleze at 2023/05/04 代码变更优化用例期望值

--step1：创建同义词；expect：创建成功
create or replace synonym syn_syn_0078 for pkg_syn_0078;

--step2：创建包1；expect：创建成功
create or replace package pkg_syn_0078 is
var1 int:=1;
procedure p1(p int);
procedure p1(p text);
function p1(col1 in int, col2 in int) return int;
end pkg_syn_0078;
/
create or replace package body pkg_syn_0078 is
procedure p1(p int) is
begin
raise info 'the number is %.',p;
var1 := p*p;
end;
procedure p1(p text) is
begin
raise info 'the text is %.',p;
end;
function p1(col1 in int, col2 in int) return int is
begin
return col1+col2;
end;
end pkg_syn_0078;
/

--step3：使用名称包名调用包1存储过程；expect：成功
call pkg_syn_0078.p1(5);
call pkg_syn_0078.p1('test');

--step4：使用名称同义词调用包1存储过程；expect：成功
call syn_syn_0078.p1(5);
call syn_syn_0078.p1('test');

--step5：使用包调用包1变量；expect：调用成功
declare
a int;
begin
a:= pkg_syn_0078.var1;
raise notice '%',a;
end;
/

--step6：使用名称同义词调用包1变量；expect：失败，同义词不支持包内变量引用
declare
a int;
begin
a:= syn_syn_0078.var1;
raise notice '%',a;
end;
/

--step7：使用名称包名调用包1函数；expect：成功
call pkg_syn_0078.p1(2,3);

--step8：使用名称同义词调用包1函数；expect：成功
call syn_syn_0078.p1(2,3);

--step9：清理数据；expect：成功
drop package pkg_syn_0078;
drop synonym syn_syn_0078;
