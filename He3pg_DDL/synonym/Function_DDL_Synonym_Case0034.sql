-- @owner: @peilinqian
-- @date: 2023/2/20
-- @testpoint: 创建包名同义词分别属于不同schema，进行同义词包的存储过程、函数引用正常，变量引用合理报错
-- @modified by @kyeleze at 2023/05/04 代码变更优化用例期望值

--step1：创建不同用户；expect：创建成功
create user u_syn_082_1 sysadmin password 'abc@123456';
create user u_syn_082_2 sysadmin password 'abc@123456';

--step2：创建同义词，使用不同schema；expect：创建成功
create or replace synonym u_syn_082_2.syn_syn_0082 for u_syn_082_1.pkg_syn_0082_1;

--step3：切换用户1，创建包1；expect：创建成功
set role u_syn_082_1 password 'abc@123456';
create or replace package pkg_syn_0082_1 is
var1 constant text := 'lili';
procedure p1(p int);
procedure p1(p text);
function f1(col1 int) return int;
function f1(col1 text) return text;
end pkg_syn_0082_1;
/
create or replace package body pkg_syn_0082_1 is
procedure p1(p int) is
begin
raise info 'the number is %.',p;
end;
procedure p1(p text) is
begin
raise info 'the text is %.',p;
end;
function f1(col1 int) return int is
begin
return col1*2;
end;
function f1(col1 text) return text is
begin
return col1||'func_new';
end;
end pkg_syn_0082_1;
/

--step4：切换用户2，使用名称同义词调用包1存储过程；expect：调用成功
set role u_syn_082_2 password 'abc@123456';
call syn_syn_0082.p1(3);
call syn_syn_0082.p1('test');

--step5：用户2下，使用名称同义词调用包1函数；expect：调用成功
call syn_syn_0082.f1(3);
call syn_syn_0082.f1('test');

--step6：用户2下，使用名称同义词调用包1变量；expect：失败，同义词不支持包内变量引用
declare
a int;
begin
a:= syn_syn_0082.var1;
raise notice '%',a;
end;
/

--step7：用户2下，创建包2，包体中引用包1的同义词syn_syn_0082调用包1的存储过程及函数；expect：成功
create or replace package pkg_syn_0082_2 is
function f1(col1 int) return int;
end pkg_syn_0082_2;
/
create or replace package body pkg_syn_0082_2 is
function f1(col1 int) return int is
begin
syn_syn_0082.p1(col1);
return syn_syn_0082.f1(col1)*6;
end;
end pkg_syn_0082_2;
/
call pkg_syn_0082_2.f1(5);

--step8：清理测试数据；expect：清理成功
set role u_syn_082_1 password 'abc@123456';
drop package pkg_syn_0082_1;
set role u_syn_082_2 password 'abc@123456';
drop package pkg_syn_0082_2;
drop synonym syn_syn_0082;
reset role;
drop user u_syn_082_1;
drop user u_syn_082_2;
