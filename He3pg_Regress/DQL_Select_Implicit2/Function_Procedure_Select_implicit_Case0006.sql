-- @testpoint: Regress, Function, Procedure_Select_implicit, SELECT 和 GROUP BY 使用列名
-- @owner: sunhuiying 
--step1：创建表并插入测试数据；expect：成功
DROP TABLE IF EXISTS test_missing_target;
CREATE TABLE test_missing_target (a int, b int, c char(8), d char);

INSERT INTO test_missing_target VALUES (0, 1, 'XXXX', 'A');
INSERT INTO test_missing_target VALUES (1, 2, 'ABAB', 'b');
INSERT INTO test_missing_target VALUES (2, 2, 'ABAB', 'c');
INSERT INTO test_missing_target VALUES (3, 3, 'BBBB', 'D');
INSERT INTO test_missing_target VALUES (4, 3, 'BBBB', 'e');
INSERT INTO test_missing_target VALUES (5, 3, 'bbbb', 'F');
INSERT INTO test_missing_target VALUES (6, 4, 'cccc', 'g');
INSERT INTO test_missing_target VALUES (7, 4, 'cccc', 'h');
INSERT INTO test_missing_target VALUES (8, 4, 'CCCC', 'I');
INSERT INTO test_missing_target VALUES (9, 4, 'CCCC', 'j');

--step6：SELECT 和 GROUP BY 使用列名；expect：成功
SELECT test_missing_target.b, count(*) FROM test_missing_target GROUP BY b ORDER BY b;
-- expect：
-- b | count 
-- ---+-------
-- 1 |     1
-- 2 |     2
-- 3 |     3
-- 4 |     4
-- (4 rows)

-- 清理表
DROP TABLE test_missing_target;