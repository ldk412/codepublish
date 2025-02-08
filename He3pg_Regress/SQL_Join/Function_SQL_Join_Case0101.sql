-- @testpoint: Regress, Function, SQL_Join, 验证合并连接中跳过标记和恢复的逻辑
-- @owner: sunhuiying 
--step1: 创建临时表 j1 和 j2；expect: 成功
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

--step4: 创建索引；expect: 成功
CREATE INDEX j1_id1_idx ON j1 (id1) WHERE id1 % 1000 = 1;

--step5: 查询数据；expect: 返回 2 行
EXPLAIN (COSTS OFF)
SELECT * FROM j1 j1
INNER JOIN j1 j2 ON j1.id1 = j2.id1 AND j1.id2 = j2.id2
WHERE j1.id1 % 1000 = 1 AND j2.id1 % 1000 = 1;

SELECT * FROM j1 j1
INNER JOIN j1 j2 ON j1.id1 = j2.id1 AND j1.id2 = j2.id2
WHERE j1.id1 % 1000 = 1 AND j2.id1 % 1000 = 1;

--step6: 清理表；expect: 成功
DROP TABLE j1;
DROP TABLE j2;
DROP TABLE j3;