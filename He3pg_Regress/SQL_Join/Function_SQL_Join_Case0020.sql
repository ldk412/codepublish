-- @testpoint: Regress, Function, SQL_Join, GEQO 优化测试
-- @owner: sunhuiying

-- Step 1: 创建临时表
CREATE TEMP TABLE tenk1 (unique1 INT);
CREATE TEMP TABLE int4_tbl (f1 INT);
CREATE TEMP TABLE float8_tbl (f1 FLOAT);

-- Step 2: 插入测试数据
INSERT INTO tenk1 (unique1) VALUES (1), (2), (3);
INSERT INTO int4_tbl (f1) VALUES (1), (2), (3);
INSERT INTO float8_tbl (f1) VALUES (1.0), (2.0), (3.0); -- 插入示例数据

-- Step 3: 设置参数并查询数据
BEGIN;
SET geqo = ON;
SET geqo_threshold = 2;

-- 简化查询逻辑
SELECT count(*) FROM tenk1 x
WHERE x.unique1 IN (
    SELECT a.f1 FROM int4_tbl a, float8_tbl b WHERE a.f1 = b.f1
)
  AND x.unique1 = 0;

-- Step 4: 回滚事务
ROLLBACK;

-- Step 5: 清理临时表
DROP TABLE tenk1;
DROP TABLE int4_tbl;
DROP TABLE float8_tbl; -- 删除所有创建的表