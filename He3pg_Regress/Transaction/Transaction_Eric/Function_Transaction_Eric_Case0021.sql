-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang
CREATE TABLE qe_errors_ic (a INT, b INT);
INSERT INTO qe_errors_ic SELECT i, i FROM generate_series(1, 10) i;
-- 测试 QD 注意到游标中的错误，预期失败 此部分代码在标准 PostgreSQL 中不适用 注意：这些函数仅在 Greenplum 数据库中有效
BEGIN;
DECLARE qe_errors_cursor CURSOR FOR SELECT * FROM qe_errors_ic WHERE qe_errors_ic.b / 0 >1;
FETCH ALL FROM qe_errors_cursor;
-- ERROR: division by zero
-- ERROR: current transaction is aborted, commands ignored until end of transaction block
SELECT 1;
ROLLBACK;
DROP TABLE qe_errors_ic;