-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 创建索引并测试查询优化，成功
CREATE TEMP TABLE INTERVAL_TBL_OF (f1 interval);
CREATE INDEX ON INTERVAL_TBL_OF USING btree (f1);
SET enable_seqscan TO false;
EXPLAIN (COSTS OFF) SELECT f1 FROM INTERVAL_TBL_OF r1 ORDER BY f1;
SELECT f1 FROM INTERVAL_TBL_OF r1 ORDER BY f1;
RESET enable_seqscan;

DROP TABLE INTERVAL_TBL_OF;