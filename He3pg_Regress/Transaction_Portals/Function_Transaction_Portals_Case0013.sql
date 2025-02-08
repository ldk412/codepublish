-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建非滚动游标，成功
BEGIN;
DECLARE foo24 NO SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;

-- 正向获取数据，成功
FETCH 1 FROM foo24;

-- 反向获取数据，预期失败
-- FETCH BACKWARD 1 FROM foo24; -- should fail
-- ERROR:  cursor can only scan forward
-- HINT:  Declare it with SCROLL option to enable backward scan.

-- 关闭游标，成功
CLOSE foo24;
END;