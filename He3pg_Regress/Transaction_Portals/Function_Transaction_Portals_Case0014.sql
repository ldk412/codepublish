-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建带持有选项的游标，成功
BEGIN;
DECLARE foo25 SCROLL CURSOR WITH HOLD FOR SELECT * FROM tenk2;

-- 正向获取数据，成功
FETCH FROM foo25;

-- 提交事务，成功
COMMIT;

-- 事务提交后继续获取数据，成功
FETCH FROM foo25;

-- 关闭游标，成功
CLOSE foo25;