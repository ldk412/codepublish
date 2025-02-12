-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例5: 测试继承表的列重命名
-- Step1: 创建表并测试列重命名
create table renameColumn (a int);
create table renameColumnChild (b int) inherits (renameColumn);
create table renameColumnAnother (c int) inherits (renameColumnChild);
-- 预期结果：成功

-- Step2: 测试重命名列失败情况
alter table renameColumnChild rename column a to d; -- 预期结果：失败
alter table only renameColumnChild rename column a to d; -- 预期结果：失败
alter table only renameColumn rename column a to d; -- 预期结果：失败
-- 预期结果：失败

-- Step3: 测试重命名列成功情况
alter table renameColumn rename column a to d; -- 预期结果：成功
alter table renameColumnChild rename column b to a; -- 预期结果：成功
-- 预期结果：成功

-- Step4: 清理测试环境
drop table renameColumnAnother;
drop table renameColumnChild;
drop table renameColumn;
-- 预期结果：成功



