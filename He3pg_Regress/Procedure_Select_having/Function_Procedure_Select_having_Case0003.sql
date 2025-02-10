-- @testpoint: Regress, Function, Procedure_Select_having, HAVING 等价于 WHERE 的情况
-- @owner: sunhuiying 
--step1：创建表并插入测试数据；expect：成功
DROP TABLE IF EXISTS test_having;
CREATE TABLE test_having (a int, b int, c char(8), d char);

INSERT INTO test_having VALUES (0, 1, 'XXXX', 'A');
INSERT INTO test_having VALUES (1, 2, 'AAAA', 'b');
INSERT INTO test_having VALUES (2, 2, 'AAAA', 'c');
INSERT INTO test_having VALUES (3, 3, 'BBBB', 'D');
INSERT INTO test_having VALUES (4, 3, 'BBBB', 'e');
INSERT INTO test_having VALUES (5, 3, 'bbbb', 'F');
INSERT INTO test_having VALUES (6, 4, 'cccc', 'g');
INSERT INTO test_having VALUES (7, 4, 'cccc', 'h');
INSERT INTO test_having VALUES (8, 4, 'CCCC', 'I');
INSERT INTO test_having VALUES (9, 4, 'CCCC', 'j');

--step3：HAVING 等价于 WHERE 的情况；expect：成功
SELECT b, c FROM test_having
	GROUP BY b, c HAVING b = 3 ORDER BY b, c;
-- expect：
-- b |    c     
-- ---+----------
-- 3 | BBBB    
-- 3 | bbbb    
-- (2 rows)

-- 清理表
DROP TABLE test_having;