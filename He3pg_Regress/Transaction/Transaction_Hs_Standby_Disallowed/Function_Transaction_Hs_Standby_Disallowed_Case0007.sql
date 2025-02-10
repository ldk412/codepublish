-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang 
-- 两阶段提交事务操作
BEGIN;
SELECT count(*) FROM hs1;
-- 正常执行
PREPARE TRANSACTION 'foobar';
-- 预期失败：预准备事务已被禁用
-- 错误：
--  ERROR:  prepared transactions are disabled
ROLLBACK;
BEGIN;
SELECT count(*) FROM hs1;
-- 正常执行
COMMIT PREPARED 'foobar';
-- 预期失败：COMMIT PREPARED 不能在事务块内运行
-- 错误：
--  ERROR:  COMMIT PREPARED cannot run inside a transaction block
ROLLBACK;
BEGIN;
SELECT count(*) FROM hs1;
-- 正常执行
PREPARE TRANSACTION 'foobar';
-- 预期失败：预准备事务已被禁用
-- 错误：
--  ERROR:  prepared transactions are disabled
ROLLBACK PREPARED 'foobar';
-- 预期失败：预准备事务标识符 "foobar" 不存在
-- 错误：
--  ERROR:  prepared transaction with identifier "foobar" does not exist
ROLLBACK;
BEGIN;
SELECT count(*) FROM hs1;
-- 正常执行
ROLLBACK PREPARED 'foobar';
-- 预期失败：ROLLBACK PREPARED 不能在事务块内运行
-- 错误：
--  ERROR: ROLLBACK PREPARED cannot run inside a transaction block
ROLLBACK;