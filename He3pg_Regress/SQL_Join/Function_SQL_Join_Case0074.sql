-- @testpoint: Regress, Function, SQL_Join, COALESCE 和 JOIN 测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和 int8_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200), (3, 4, 3000, 30, 300);
INSERT INTO int8_tbl VALUES (123456, 4567890123456789), (4567890123456789, 4567890123456789);

--step3: 查询数据；expect: 返回 0 行
SELECT q1, unique2, thousand, hundred
FROM int8_tbl a LEFT JOIN tenk1 b ON q1 = unique2
WHERE COALESCE(thousand, 123) = q1 AND q1 = COALESCE(hundred, 123);

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int8_tbl;