-- @testpoint: Regress, Function, SQL_Join, 更复杂的唯一连接排列组合
-- @owner: sunhuiying 
--step1: 创建表 j1、j2 和 j3；expect: 成功
CREATE TABLE j1 (id1 INT, id2 INT, PRIMARY KEY(id1, id2));
CREATE TABLE j2 (id1 INT, id2 INT, PRIMARY KEY(id1, id2));
CREATE TABLE j3 (id1 INT, id2 INT, PRIMARY KEY(id1, id2));

--step2: 插入数据；expect: 成功
INSERT INTO j1 VALUES (1, 1), (1, 2);
INSERT INTO j2 VALUES (1, 1);
INSERT INTO j3 VALUES (1, 1);

--step3: 分析表；expect: 成功
ANALYZE j1;
ANALYZE j2;
ANALYZE j3;

--step4: 查询数据；expect: 返回 2 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1 INNER JOIN j2 ON j1.id1 = j2.id1;

--step5: 查询数据；expect: 返回 1 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1
INNER JOIN j2 ON j1.id1 = j2.id1 AND j1.id2 = j2.id2;

--step6: 查询数据；expect: 返回 1 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1
INNER JOIN j2 ON j1.id1 = j2.id1 WHERE j1.id2 = 1;

--step7: 查询数据；expect: 返回 1 行
EXPLAIN (VERBOSE, COSTS OFF)
SELECT * FROM j1
LEFT JOIN j2 ON j1.id1 = j2.id1 WHERE j1.id2 = 1;

--step8: 清理表；expect: 成功
DROP TABLE j1;
DROP TABLE j2;
DROP TABLE j3;