-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例1: 测试表的继承和列操作
-- Step1: 创建父表并插入数据
drop table if exists parent;
create table parent (a int, b int, c int);
insert into parent values (1, 2, 3);
-- 预期结果：成功

-- Step2: 修改父表结构并创建子表
alter table parent drop a;
create table child (d varchar(255)) inherits (parent);
insert into child values (12, 13, 'testing');
-- 预期结果：成功

-- Step3: 查询父表和子表的数据
select * from parent;
select * from child;
-- 预期结果：成功

-- Step4: 继续修改父表结构并查询数据
alter table parent drop c;
select * from parent;
select * from child;
-- 预期结果：成功

-- Step5: 清理测试环境
drop table child;
drop table parent;
-- 预期结果：成功


