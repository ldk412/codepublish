-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例38: 测试对象的schema更改
-- Step1: 创建schema
create schema alter1;
create schema alter2;
-- 预期结果：成功

-- Step2: 创建表、视图、函数、域、类型等对象
create table alter1.t1(f1 serial primary key, f2 int check (f2 > 0));
create view alter1.v1 as select * from alter1.t1;
create function alter1.plus1(int) returns int as 'select $1+1' language sql;
create domain alter1.posint integer check (value > 0);
create type alter1.ctype as (f1 int, f2 text);
-- 预期结果：成功

-- Step3: 更改对象的schema
alter table alter1.t1 set schema alter2;
alter table alter1.v1 set schema alter2;
alter function alter1.plus1(int) set schema alter2;
alter domain alter1.posint set schema alter2;
alter type alter1.ctype set schema alter2;
-- 预期结果：成功

-- Step4: 插入数据并查询
insert into alter2.t1(f2) values(13);
insert into alter2.t1(f2) values(14);
select * from alter2.t1;
select * from alter2.v1;
-- 预期结果：成功

-- Step5: 清理测试环境
drop schema alter1;
drop schema alter2 cascade;
-- 预期结果：成功



