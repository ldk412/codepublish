-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例4: 测试继承表的列删除和重命名
-- Step1: 创建表并测试列删除
create table dropColumn (a int, b int, e int);
create table dropColumnChild (c int) inherits (dropColumn);
create table dropColumnAnother (d int) inherits (dropColumnChild);
-- 预期结果：成功

-- Step2: 测试删除列失败情况
alter table dropColumnchild drop column a; -- 预期结果：失败
alter table only dropColumnChild drop column b; -- 预期结果：失败
-- 预期结果：失败

-- Step3: 测试删除列成功情况
alter table only dropColumn drop column e; -- 预期结果：成功
alter table dropColumnChild drop column c; -- 预期结果：成功
alter table dropColumn drop column a; -- 预期结果：成功
-- 预期结果：成功

-- Step4: 清理测试环境
drop table dropColumnAnother;
drop table dropColumnChild;
drop table dropColumn;
-- 预期结果：成功



