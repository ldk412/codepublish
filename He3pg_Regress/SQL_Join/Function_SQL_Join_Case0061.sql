-- @testpoint: Regress, Function, SQL_Join, COALESCE 测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 a 和 b
CREATE TEMP TABLE a (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE b (q1 BIGINT, q2 BIGINT);

-- Step 2: 插入测试数据
INSERT INTO a VALUES (123, 456), (4567890123456789, 123);
INSERT INTO b VALUES (123, 456), (123, 456), (456, 789), (4567890123456789, 123);

-- Step 3: 查询数据
SELECT a.q2, COUNT(t2.*) AS count
FROM a
         LEFT JOIN (
    SELECT q1, CASE WHEN q2 = 1 THEN 1 ELSE q2 END AS q2
    FROM b
) t2 ON (a.q2 = t2.q1)
GROUP BY a.q2
ORDER BY a.q2;

-- Step 4: 清理临时表
DROP TABLE a;
DROP TABLE b;