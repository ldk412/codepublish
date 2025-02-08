-- @testpoint: Regress, Function, SQL_Join, 空表 JOIN 测试
-- @owner: sunhuiying

-- Step 1: 创建临时表
CREATE TEMP TABLE tenk1 (unique1 INT, aa INT, bb INT);
CREATE TEMP TABLE b (unique1 INT, aa INT, bb INT);

-- Step 2: 查询数据
SELECT
    tenk1.aa AS tenk1_aa,
    tenk1.bb AS tenk1_bb,
    tenk1.unique1 AS tenk1_unique1,
    b.unique1 AS b_unique1
FROM tenk1
         RIGHT JOIN b
                    ON tenk1.aa = b.unique1
WHERE b.bb IS NULL;

-- Step 3: 清理临时表
DROP TABLE tenk1;
DROP TABLE b;