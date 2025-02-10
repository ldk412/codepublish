-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 执行 MPP-21916 测试，预期成功
CREATE TABLE a (i INT, j INT);
INSERT INTO a (SELECT i, i * i FROM generate_series(1, 10) as i);
SELECT a.* FROM a WHERE a.j NOT IN (SELECT j FROM a a2 WHERE a2.j = a.j AND a2.i = 1) AND a.i = 1;
SELECT a.* FROM a INNER JOIN a b ON a.i = b.i WHERE a.j NOT IN (SELECT j FROM a a2 WHERE a2.j = b.j) AND a.i = 1;
DROP TABLE a;