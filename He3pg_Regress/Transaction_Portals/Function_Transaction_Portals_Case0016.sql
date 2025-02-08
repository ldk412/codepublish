-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建参数化游标，成功
BEGIN;
CREATE FUNCTION declares_cursor(text)
   RETURNS void
   AS 'DECLARE c CURSOR FOR SELECT stringu1 FROM tenk1 WHERE stringu1 LIKE $1;'
   LANGUAGE SQL;

-- 调用函数，成功
SELECT declares_cursor('AB%');

-- 获取所有数据，成功
FETCH ALL FROM c;

-- 回滚事务，成功
ROLLBACK;