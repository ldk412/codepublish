-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 多次查询表 hs1
SELECT count(*) AS should_be_1 FROM hs1;
SELECT count(*) AS should_be_1 FROM hs1;
SELECT count(*) AS should_be_1 FROM hs1;
-- 预期：每次查询都成功，返回 1 行
-- 结果：
--  should_be_1
-- -------------
--            1
-- (1 row)
--  should_be_1
-- -------------
--            1
-- (1 row)
--  should_be_1
-- -------------
--            1
-- (1 row)