-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 声明游标并获取数据，成功
BEGIN;
EXPLAIN (COSTS OFF) DECLARE c2 CURSOR FOR SELECT generate_series(1,3) AS g;
EXPLAIN (COSTS OFF) DECLARE c2 SCROLL CURSOR FOR SELECT generate_series(1,3) AS g;
DECLARE c2 SCROLL CURSOR FOR SELECT generate_series(1,3) AS g;

-- 获取数据，成功
FETCH ALL IN c2;

-- 反向获取数据，成功
FETCH BACKWARD ALL IN c2;

-- 回滚事务，成功
ROLLBACK;