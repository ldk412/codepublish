-- @owner: @peilinqian
-- @date: 2023/2/18
-- @testpoint: 创建包名同义词，不同包体创建存储过程中引用同义词包内存储过程(包括重载场景)正常，引用变量合理报错
-- @modified by @kyeleze at 2023/05/04 代码变更优化用例期望值

--step1：创建pkg_syn_0079_1同义词syn_syn_0079；expect：成功
create or replace synonym syn_syn_0079 for pkg_syn_0079_1;

--step2：创建包1，命名pkg_syn_0079_1；expect：成功
create or replace package pkg_syn_0079_1 is
var1 int:=1;
procedure p1(p int);
procedure p1(p text);
end pkg_syn_0079_1;
/
create or replace package body pkg_syn_0079_1 is
procedure p1(p int) is
begin
raise info 'the number is %.',p;
var1 :=p*p;
raise info 'the var1 is %.',var1;
end;
procedure p1(p text) is
begin
raise info 'the text is %.',p;
end;
end pkg_syn_0079_1;
/

--step3：创建包2，包体中引用包1的同义词syn_syn_0079调用包1的存储过程；expect：成功
create or replace package pkg_syn_0079_2 is
procedure p1(p int);
end pkg_syn_0079_2;
/
create or replace package body pkg_syn_0079_2 is
procedure p1(p int) is
begin
syn_syn_0079.p1(p);
end;
end pkg_syn_0079_2;
/

--step4：调用包2的存储过程；expect：成功
call pkg_syn_0079_2.p1(5);

--step5：创建包2，包体中引用包1的同义词syn_syn_0079调用包1的变量；expect：成功
create or replace package pkg_syn_0079_2 is
procedure p1(result out int);
end pkg_syn_0079_2;
/
create or replace package body pkg_syn_0079_2 is
procedure p1(result out int) is
begin
result := syn_syn_0079.var1;
end;
end pkg_syn_0079_2;
/

--step6：调用包2的存储过程；expect：失败；不支持同义词引用包内变量，虽然step5可以创建成功，但是调用失败。
call pkg_syn_0079_2.p1(1);

--step7：清理数据；expect：成功
drop package pkg_syn_0079_1;
drop package pkg_syn_0079_2;
drop synonym syn_syn_0079;
