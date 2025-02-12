-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例34: 测试锁级别
-- Step1: 测试锁级别
begin; alter table alterlock alter column f2 set statistics 150;
select * from my_locks order by 1;
rollback;
-- 预期结果：成功

begin; alter table alterlock cluster on alterlock_pkey;
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock set without cluster;
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock set (fillfactor = 100);
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock reset (fillfactor);
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock set (toast.autovacuum_enabled = off);
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock set (autovacuum_enabled = off);
select * from my_locks order by 1;
commit;
-- 预期结果：成功

begin; alter table alterlock alter column f2 set (n_distinct = 1);
select * from my_locks order by 1;
rollback;
-- 预期结果：成功

