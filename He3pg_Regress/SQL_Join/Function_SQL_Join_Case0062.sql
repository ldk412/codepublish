-- @testpoint: Regress, Function, SQL_Join, FULL OUTER JOIN 和 INNER JOIN 测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 a 和 b
CREATE TEMP TABLE a (q1 BIGINT);
CREATE TEMP TABLE b (q2 BIGINT);

-- Step 2: 插入测试数据
INSERT INTO a VALUES (123), (456), (-4567890123456789), (4567890123456789);
INSERT INTO b VALUES (123), (456), (4567890123456789);

-- Step 3: 创建临时表 tenk1 并插入测试数据
CREATE TEMP TABLE tenk1 (unique2 BIGINT);
INSERT INTO tenk1 VALUES (123), (456), (4567890123456789);

-- Step 4: 查询数据
SELECT qq, c.unique2
FROM
    (SELECT COALESCE(q1, 0) AS qq FROM a) AS ss1
        FULL OUTER JOIN
    (SELECT COALESCE(q2, -1) AS qq FROM b) AS ss2
    USING (qq)
        INNER JOIN tenk1 c ON qq = c.unique2;

-- Step 5: 清理临时表
DROP TABLE a;
DROP TABLE b;
DROP TABLE tenk1;