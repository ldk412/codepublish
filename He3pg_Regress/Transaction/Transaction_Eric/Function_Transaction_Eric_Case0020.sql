-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试 QD 注意到 QE 中的错误，预期失败 此部分代码在标准 PostgreSQL 中不适用 注意：这些函数仅在 Greenplum 数据库中有效
CREATE TABLE qe_errors_ic (a INT, b INT);
INSERT INTO qe_errors_ic SELECT i, i FROM generate_series(1, 10) i;
-- 这条语句会导致错误：ERROR: division by zero
SELECT count(*) FROM qe_errors_ic
GROUP BY a, b
HAVING sum(a) > (SELECT max(a) FROM qe_errors_ic WHERE a/0 > 1); -- ERROR
DROP TABLE qe_errors_ic;