-- @testpoint: Regress, Function, SQL_Join, 规划器标记连接为唯一的能力
-- @owner: sunhuiying 
--step1: 创建表 j1、j2 和 j3；expect: 成功
CREATE TABLE j1 (id INT PRIMARY KEY);
CREATE TABLE j2 (id INT PRIMARY KEY);
CREATE TABLE j3 (id INT);

--step2: 插入数据；expect: 成功
INSERT INTO j1 VALUES (1), (2), (3);
INSERT INTO j2 VALUES (1), (2), (3);
INSERT INTO j3 VALUES (1), (1);

--step3: 分析表；expect: 成功
ANALYZE j1;
ANALYZE j2;
ANALYZE j3;

--step4: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 INNER JOIN j2 ON j1.id = j2.id;

--step5: 查询数据；expect: 返回 0 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 INNER JOIN j2 ON j1.id > j2.id;

--step6: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 INNER JOIN j3 ON j1.id = j3.id;

--step7: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 LEFT JOIN j2 ON j1.id = j2.id;

--step8: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 RIGHT JOIN j2 ON j1.id = j2.id;

--step9: 查询数据；expect: 返回 6 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 FULL JOIN j2 ON j1.id = j2.id;

--step10: 查询数据；expect: 返回 9 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 CROSS JOIN j2;

--step11: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 NATURAL JOIN j2;

--step12: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1
INNER JOIN (SELECT DISTINCT id FROM j3) j3 ON j1.id = j3.id;

--step13: 查询数据；expect: 返回 3 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1
INNER JOIN (SELECT id FROM j3 GROUP BY id) j3 ON j1.id = j3.id;

--step14: 清理表；expect: 成功
DROP TABLE j1;
DROP TABLE j2;
DROP TABLE j3;