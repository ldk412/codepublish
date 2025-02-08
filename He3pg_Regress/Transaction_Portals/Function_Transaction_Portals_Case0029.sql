-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建函数并声明游标，成功
BEGIN;
CREATE FUNCTION nochange(int) RETURNS int AS 'SELECT $1 LIMIT 1' LANGUAGE SQL STABLE;
DECLARE c CURSOR FOR SELECT * FROM int8_tbl LIMIT nochange(3);

-- 获取数据，成功
FETCH ALL FROM c;

-- 反向获取数据，成功
MOVE BACKWARD ALL IN c;
FETCH ALL FROM c;

-- 回滚事务，成功
ROLLBACK;