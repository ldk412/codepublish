-- @testpoint: Regress, Function, SQL_Join, FULL JOIN 测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 a 和 b
CREATE TEMP TABLE a (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE b (q1 BIGINT, q2 BIGINT);

-- Step 2: 插入测试数据
INSERT INTO a VALUES (123, 456), (4567890123456789, 123);
INSERT INTO b VALUES (123, 456), (123, 456), (456, 789), (4567890123456789, 123);

-- Step 3: 查询数据
SELECT a.q2, COUNT(b.*) AS b_count
FROM a
         LEFT JOIN b ON (a.q2 = b.q1)
GROUP BY a.q2
ORDER BY a.q2;

-- Step 4: 清理临时表
DROP TABLE a;
DROP TABLE b;