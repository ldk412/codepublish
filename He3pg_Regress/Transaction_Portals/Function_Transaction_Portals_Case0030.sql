-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 声明游标并获取数据，成功
BEGIN;
EXPLAIN (COSTS OFF) DECLARE c1 CURSOR FOR SELECT (SELECT 42) AS x;
EXPLAIN (COSTS OFF) DECLARE c1 SCROLL CURSOR FOR SELECT (SELECT 42) AS x;
DECLARE c1 SCROLL CURSOR FOR SELECT (SELECT 42) AS x;

-- 获取数据，成功
FETCH ALL IN c1;

-- 反向获取数据，成功
FETCH BACKWARD ALL IN c1;

-- 回滚事务，成功
ROLLBACK;