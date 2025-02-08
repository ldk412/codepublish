-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang
-- 创建临时表
CREATE TEMP TABLE pcachetest AS SELECT * FROM int8_tbl;
PREPARE prepstmt AS SELECT * FROM pcachetest;
PREPARE prepstmt2(bigint) AS SELECT * FROM pcachetest WHERE q1 = $1;
-- 删除表
DROP TABLE pcachetest;
-- 执行之前的准备语句，验证计划失效
EXECUTE prepstmt; -- 预期失败：表不存在
-- 错误：
--  ERROR:  relation "pcachetest" does not exist
EXECUTE prepstmt2(123); -- 预期失败：表不存在
-- 错误：
--  ERROR:  relation "pcachetest" does not exist