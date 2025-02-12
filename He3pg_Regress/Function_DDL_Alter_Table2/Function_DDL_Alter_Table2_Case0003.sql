-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例3: 测试COPY命令的使用
-- Step1: 创建表并插入数据
drop table if exists attest;
create table attest (a int4, b int4, c int4);
insert into attest values (1,2,3);
-- 预期结果：成功

-- Step2: 测试COPY命令
alter table attest drop a;
copy attest to stdout; -- 预期结果：失败
copy attest(a) to stdout; -- 预期结果：失败
copy attest("........pg.dropped.1........") to stdout; -- 预期结果：失败
copy attest from stdin;
10	11	12
\.
select * from attest;
-- 预期结果：成功

-- Step3: 清理测试环境
drop table attest;
-- 预期结果：成功



