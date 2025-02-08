-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建临时表和函数，成功
CREATE TEMP TABLE tt1(f1 int);
CREATE FUNCTION count_tt1_v() RETURNS int8 AS 'SELECT count(*) FROM tt1' LANGUAGE SQL VOLATILE;
CREATE FUNCTION count_tt1_s() RETURNS int8 AS 'SELECT count(*) FROM tt1' LANGUAGE SQL STABLE;

-- 插入数据并声明游标，成功
BEGIN;
INSERT INTO tt1 VALUES (1);
DECLARE c1 CURSOR FOR SELECT count_tt1_v(), count_tt1_s();
INSERT INTO tt1 VALUES (2);

-- 获取数据，成功
FETCH ALL FROM c1;

-- 回滚事务，成功
ROLLBACK;

-- 插入数据并声明带持有选项的游标，成功
BEGIN;
INSERT INTO tt1 VALUES (1);
DECLARE c2 CURSOR WITH HOLD FOR SELECT count_tt1_v(), count_tt1_s();
INSERT INTO tt1 VALUES (2);

-- 提交事务，成功
COMMIT;

-- 删除数据并获取数据，成功
DELETE FROM tt1;
FETCH ALL FROM c2;

-- 删除函数，成功
DROP FUNCTION count_tt1_v();
DROP FUNCTION count_tt1_s();