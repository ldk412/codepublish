-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang
-- 创建临时表
CREATE TEMP TABLE pcachetest AS SELECT * FROM int8_tbl;
-- 创建带参数的准备语句
PREPARE prepstmt2(bigint) AS SELECT * FROM pcachetest WHERE q1 = $1;
EXECUTE prepstmt2(123);
-- 预期：成功执行，返回匹配 `q1 = 123` 的数据
-- 结果：
--  q1  |        q2
-- -----+------------------
--  123 |              456
--  123 | 4567890123456789
-- (2 rows)