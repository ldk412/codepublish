-- @testpoint: Regress, Function, SQL_Join, COUNT 和 JOIN 的测试
-- @owner: sunhuiying 
--step1: 创建临时表 t1 和 t2；expect: 成功
CREATE TEMP TABLE t1 (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE t2 (q1 BIGINT, q2 BIGINT);

--step2: 插入数据；expect: 成功
INSERT INTO t1 VALUES (-4567890123456789, 123), (123, 456);
INSERT INTO t2 VALUES (123, 456), (123, 456), (456, 789), (4567890123456789, 123);

--step3: 查询数据；expect: 返回 4 行
SELECT t1.q2, COUNT(t2.*) AS count
FROM t1 LEFT JOIN t2 ON (t1.q2 = t2.q1)
GROUP BY t1.q2
ORDER BY t1.q2;

--step4: 清理临时表；expect: 成功
DROP TABLE t1;
DROP TABLE t2;