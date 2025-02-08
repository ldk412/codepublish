-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建带持有选项的游标，成功
BEGIN;
DECLARE foo26 CURSOR WITH HOLD FOR SELECT * FROM tenk1 ORDER BY unique2;

-- 回滚事务，成功
ROLLBACK;

-- 尝试获取数据，预期失败
-- FETCH FROM foo26; -- should fail
-- ERROR:  cursor "foo26" does not exist