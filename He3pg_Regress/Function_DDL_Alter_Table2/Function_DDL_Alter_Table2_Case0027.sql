-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例27: 测试`IF EXISTS`选项
-- Step1: 创建表并测试`IF EXISTS`选项
create table dropColumnExists ();
-- 预期结果：成功

-- Step2: 测试删除不存在的列失败情况
alter table dropColumnExists drop column non_existing; -- 预期结果：失败
-- 预期结果：失败

-- Step3: 测试删除不存在的列成功情况
alter table dropColumnExists drop column if exists non_existing; -- 预期结果：成功
-- 预期结果：成功

-- Step4: 清理测试环境
drop table dropColumnExists;
-- 预期结果：成功



