-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang
-- 创建表，预期成功
drop table if exists INT8_TBL;
CREATE TABLE INT8_TBL(q1 int8, q2 int8);
INSERT INTO INT8_TBL VALUES('  123   ','  456');
INSERT INTO INT8_TBL VALUES('123   ','4567890123456789');
INSERT INTO INT8_TBL VALUES('4567890123456789','123');
INSERT INTO INT8_TBL VALUES(+4567890123456789,'4567890123456789');
INSERT INTO INT8_TBL VALUES('+4567890123456789','-4567890123456789');
-- 创建临时表
CREATE TEMP TABLE pcachetest AS SELECT * FROM int8_tbl;
-- 创建并使用缓存计划
PREPARE prepstmt AS SELECT * FROM pcachetest;
EXECUTE prepstmt;
-- 预期：成功执行，返回表中的数据
-- 结果：
--         q1        |        q2
-- ------------------+-------------------
--               123 |               456
--               123 |  4567890123456789
--  4567890123456789 |               123
--  4567890123456789 |  4567890123456789
--  4567890123456789 | -4567890123456789
-- (5 rows)