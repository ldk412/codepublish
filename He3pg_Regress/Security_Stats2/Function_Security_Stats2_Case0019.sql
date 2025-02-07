-- @testpoint: Regress, Function, Security_Stats2
-- @owner: wuxiaofeng 
-- 预期结果：成功
Drop Table if exists ab1;
CREATE TABLE ab1 (a INTEGER, b INTEGER);
CREATE TABLE ab1c () INHERITS (ab1);
INSERT INTO ab1 VALUES (1,1);
CREATE STATISTICS ab1_a_b_stats ON a, b FROM ab1;
ANALYZE ab1;
DROP TABLE ab1 CASCADE;