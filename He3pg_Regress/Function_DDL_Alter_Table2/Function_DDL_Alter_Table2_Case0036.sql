-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例36: 测试触发器-锁，预期结果：成功
-- Step1: 增加外键
begin;
select * from my_locks order by 1;
alter table alterlock2 add foreign key (f1) references alterlock (f1);
select * from my_locks order by 1;
rollback;
-- 预期结果：成功

begin;
alter table alterlock2
add constraint alterlock2nv foreign key (f1) references alterlock (f1) NOT VALID;
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin;
alter table alterlock2 validate constraint alterlock2nv;
select * from my_locks order by 1;
rollback;
-- 预期结果：成功

-- Step2: 清理测试环境
drop table if exists alterlock2 cascade;
drop table if exists alterlock;
drop view  if exists my_locks;
drop type  if exists lockmodes;
-- 预期结果：成功


