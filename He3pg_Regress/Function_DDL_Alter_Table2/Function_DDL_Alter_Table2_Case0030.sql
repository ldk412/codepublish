-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例30: 测试继承表的列删除和查询（特殊情况）
-- Step1: 创建表并测试列删除
create table p1 (f1 int, f2 int);
create table c1 (f1 int not null) inherits(p1);
-- 预期结果：成功

-- Step2: 测试删除继承列失败情况
alter table c1 drop column f1; -- 预期结果：失败
-- 预期结果：失败

-- Step3: 测试删除父表列成功情况
alter table p1 drop column f1; -- 预期结果：成功
-- 预期结果：成功

-- Step4: 查询子表列
select f1 from c1; -- 预期结果：成功（f1不再是继承列）
alter table c1 drop column f1; -- 预期结果：成功
-- 预期结果：成功

-- Step5: 清理测试环境
drop table p1 cascade;
-- 预期结果：成功



