-- @testpoint: Regress, Function, Security_Stats2
-- @owner: wuxiaofeng 
-- 预期结果：成功
Drop Table if exists ab1;
CREATE TABLE ab1 (a INTEGER, b INTEGER, c INTEGER);

CREATE STATISTICS ab1_b_c_stats ON b, c FROM ab1;
CREATE STATISTICS ab1_a_b_c_stats ON a, b, c FROM ab1;
CREATE STATISTICS ab1_b_a_stats ON b, a FROM ab1;
ALTER TABLE ab1 DROP COLUMN a;
\d ab1