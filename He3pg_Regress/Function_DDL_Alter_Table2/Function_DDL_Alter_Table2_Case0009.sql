-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例9: 测试多级继承表的列删除
-- Step1: 创建表并测试列删除
create table p1 (f1 int, f2 int);
create table c1 (f1 int not null) inherits(p1);
-- 预期结果：成功

-- Step2: 测试删除继承列失败情况
alter table c1 drop column f1; -- 预期结果：失败
-- 预期结果：失败

-- Step3: 测试删除父表列成功情况
alter table only p1 drop column f1; -- 预期结果：成功
-- 预期结果：成功

-- Step4: 测试删除子表列成功情况
alter table c1 drop column f1; -- 预期结果：成功
-- 预期结果：成功

-- Step5: 清理测试环境
drop table p1 cascade;
-- 预期结果：成功



