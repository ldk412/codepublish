-- @testpoint: Regress, Function, SQL_Join, CASE 和 LEFT JOIN 测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和 int4_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200), (3, 4, 3000, 30, 300);
INSERT INTO int4_tbl VALUES (0), (123), (456);

--step3: 查询数据；expect: 返回 1 行
SELECT f1, unique2, CASE WHEN unique2 IS NULL THEN f1 ELSE 0 END
FROM int4_tbl a LEFT JOIN tenk1 b ON f1 = unique2
WHERE CASE WHEN unique2 IS NULL THEN f1 ELSE 0 END = 0;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int4_tbl;