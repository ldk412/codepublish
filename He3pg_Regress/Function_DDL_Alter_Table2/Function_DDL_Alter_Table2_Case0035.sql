-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例35: 测试混合选项锁级别
-- Step1: 测试混合选项锁级别
begin; alter table alterlock set (autovacuum_enabled = off, fillfactor = 80);
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock alter column f2 set storage extended;
select * from my_locks order by 1;
rollback;
-- 预期结果：成功

begin; alter table alterlock alter column f2 set default 'x';
select * from my_locks order by 1;
rollback;
-- 预期结果：成功

