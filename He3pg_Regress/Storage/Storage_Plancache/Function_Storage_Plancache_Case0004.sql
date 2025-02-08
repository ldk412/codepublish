-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang
-- 重新创建临时表
DROP TABLE IF EXISTS pcachetest;
CREATE TEMP TABLE pcachetest AS SELECT * FROM int8_tbl ORDER BY 2;
PREPARE prepstmt AS SELECT * FROM pcachetest;
PREPARE prepstmt2(bigint) AS SELECT * FROM pcachetest WHERE q1 = $1;
-- 执行之前的准备语句，验证计划重新生效
EXECUTE prepstmt;
-- 预期：成功执行，返回表中的数据
-- 结果：
--         q1        |        q2
-- ------------------+-------------------
--  4567890123456789 | -4567890123456789
--  4567890123456789 |               123
--               123 |               456
--               123 |  4567890123456789
--  4567890123456789 |  4567890123456789
-- (5 rows)
EXECUTE prepstmt2(123);
-- 预期：成功执行，返回匹配 `q1 = 123` 的数据
-- 结果：
--  q1  |        q2
-- -----+------------------
--  123 |              456
--  123 | 4567890123456789
-- (2 rows)