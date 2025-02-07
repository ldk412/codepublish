-- @testpoint: Regress, Function, Security_Stats2
-- @owner: wuxiaofeng 
-- 用例描述7：测试 SET STATISTICS 0
-- 预期结果：成功
CREATE TABLE ab1 (a INTEGER, b INTEGER);
ALTER TABLE ab1 ALTER a SET STATISTICS 0;
INSERT INTO ab1 SELECT a, a%23 FROM generate_series(1, 1000) a;
CREATE STATISTICS ab1_a_b_stats ON a, b FROM ab1;
ANALYZE ab1;
ALTER TABLE ab1 ALTER a SET STATISTICS -1;
ANALYZE ab1 (a);
ANALYZE ab1;
DROP TABLE ab1;