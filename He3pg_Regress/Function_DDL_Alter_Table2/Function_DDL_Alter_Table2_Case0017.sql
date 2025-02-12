-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例17: 测试继承表的`WITH/WITHOUT OIDS`选项（特殊情况）
-- Step1: 创建表并测试`WITH OIDS`选项
create table altwithoid (col integer) without oids;
-- 预期结果：成功

-- Step2: 创建继承表
create table altinhoid () inherits (altwithoid) with oids; --失败
-- 预期结果：成功

-- Step3: 清理测试环境
drop table altwithoid cascade;
-- 预期结果：成功



