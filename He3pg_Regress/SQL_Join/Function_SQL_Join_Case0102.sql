-- @testpoint: Regress, Function, SQL_Join, 验证半连接内部是否被视为唯一
-- @owner: sunhuiying

-- Step 1: 创建表 onek 和 tenk1
CREATE TABLE onek (unique1 INT PRIMARY KEY);
CREATE TABLE tenk1 (unique1 INT, thousand INT, hundred INT);

-- Step 2: 插入数据
INSERT INTO onek VALUES (1), (2), (3);
INSERT INTO tenk1 VALUES (1, 1000, 100), (2, 2000, 200), (3, 3000, 300);

-- Step 3: 查询数据
EXPLAIN (VERBOSE, COSTS OFF)
SELECT t1.unique1, t2.hundred
FROM onek t1, tenk1 t2
WHERE EXISTS (
    SELECT 1 FROM tenk1 t3
    WHERE t3.thousand = t1.unique1 AND t3.thousand = t2.hundred
)
  AND t1.unique1 < 1;

-- Step 4: 创建表 j3
CREATE TABLE j3 AS SELECT unique1, thousand FROM tenk1;

-- Step 5: 添加唯一索引
CREATE UNIQUE INDEX j3_unique_idx ON j3(unique1, thousand);

-- Step 6: 查询数据
EXPLAIN (VERBOSE, COSTS OFF)
SELECT t1.unique1, t2.hundred
FROM onek t1, tenk1 t2
WHERE EXISTS (
    SELECT 1 FROM j3
    WHERE j3.unique1 = t1.unique1 AND j3.thousand = t2.hundred
)
  AND t1.unique1 < 1;

-- Step 7: 清理表
DROP TABLE onek;
DROP TABLE tenk1;
DROP TABLE j3;