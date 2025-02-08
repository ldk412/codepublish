-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建二进制游标，成功
BEGIN;
DECLARE bc BINARY CURSOR FOR SELECT * FROM tenk1;

-- 获取数据，成功
FETCH ALL IN bc;

-- 关闭游标，成功
CLOSE bc;

-- 回滚事务，成功
ROLLBACK;