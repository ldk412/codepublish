-- @testpoint: Regress, Function, SQL_Join, COALESCE 测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 a 和 b
CREATE TEMP TABLE a (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE b (q1 BIGINT, q2 BIGINT);

-- Step 2: 插入测试数据
-- 假设需要插入一些示例数据以验证查询逻辑
INSERT INTO a VALUES (123, 456), (4567890123456789, 123);
INSERT INTO b VALUES (123, 456), (123, 456), (456, 789), (4567890123456789, 123);

-- Step 3: 查询数据
SELECT a.q2, COUNT(t2.*) AS t2_count
FROM a
         LEFT JOIN (
    SELECT q1, CASE WHEN q2 = 1 THEN 1 ELSE q2 END AS q2
    FROM b -- 假设你想使用表 b 而不是 int8_tbl
) t2 ON (a.q2 = t2.q1)
GROUP BY a.q2
ORDER BY a.q2;

-- Step 4: 清理临时表
DROP TABLE a;
DROP TABLE b;