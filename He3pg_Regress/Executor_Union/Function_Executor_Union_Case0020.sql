-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang

-- 在处理参数化追加关系路径时,检查是否可以正确处理代价较高的连接条件,确保优化器在面对高成本条件时仍能选择高效的查询路径，预期成功
drop table if exists INT4_TBL;
CREATE TABLE INT4_TBL(f1 int4);
INSERT INTO INT4_TBL(f1) VALUES ('   0  ');
INSERT INTO INT4_TBL(f1) VALUES ('123456     ');
INSERT INTO INT4_TBL(f1) VALUES ('    -123456');

CREATE FUNCTION expensivefunc(int) RETURNS int
LANGUAGE plpgsql IMMUTABLE STRICT COST 10000
AS $$BEGIN RETURN $1; END$$;

drop table if exists t3;
CREATE TEMP TABLE t3 AS SELECT generate_series(-1000,1000) AS x;
CREATE INDEX t3i ON t3 (expensivefunc(x));
ANALYZE t3;

EXPLAIN (COSTS OFF)
SELECT * FROM
((SELECT * FROM t3 a UNION ALL SELECT * FROM t3 b) ss
JOIN int4_tbl ON f1 = expensivefunc(x));

DROP TABLE t3;
DROP FUNCTION expensivefunc(int);