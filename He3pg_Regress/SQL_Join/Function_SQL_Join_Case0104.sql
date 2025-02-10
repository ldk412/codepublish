-- @testpoint: Regress, Function, SQL_Join, 验证半连接内部是否被视为唯一
-- @owner: sunhuiying

--step1: 创建表
CREATE TABLE onek (unique1 INT PRIMARY KEY);
CREATE TABLE tenk1 (unique1 INT, thousand INT, tenthous INT);

--step2: 插入数据
INSERT INTO onek VALUES (1), (2), (3);
INSERT INTO tenk1 VALUES (1, 1000, 100), (2, 2000, 200), (3, 3000, 300);

--step3: 创建表 j3
CREATE TABLE j3 AS SELECT unique1, thousand FROM tenk1;

--step4: 添加唯一索引
CREATE UNIQUE INDEX j3_unique_idx ON j3(unique1, thousand);

--step5: 查询数据
EXPLAIN (VERBOSE, COSTS OFF)
SELECT t1.unique1, t2.tenthous -- 假设 t2.tenthous 是目标列
FROM onek t1
         JOIN tenk1 t2 ON t1.unique1 = t2.unique1
WHERE EXISTS (
    SELECT 1
    FROM j3
    WHERE j3.unique1 = t1.unique1 AND j3.thousand = t2.thousand
);

--step6: 清理表
DROP TABLE onek;
DROP TABLE tenk1;
DROP TABLE j3;