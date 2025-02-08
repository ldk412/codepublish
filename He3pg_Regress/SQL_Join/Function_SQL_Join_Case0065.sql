-- @testpoint: Regress, Function, SQL_Join, PlaceHolderVar 的传播测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和 int8_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (q1 INT, q2 INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (0, 123), (123, 456), (123456789, 123456789);
INSERT INTO int8_tbl VALUES (123, 123456789), (123456789, 123);

--step3: 查询数据；expect: 返回 8 行
SELECT * FROM
    int8_tbl t1 LEFT JOIN
    (SELECT q1 AS x, 42 AS y FROM int8_tbl t2) ss
    ON t1.q2 = ss.x
WHERE 1 = (SELECT 1 FROM int8_tbl t3 WHERE ss.y IS NOT NULL LIMIT 1)
ORDER BY t1.q1, t1.q2;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int8_tbl;