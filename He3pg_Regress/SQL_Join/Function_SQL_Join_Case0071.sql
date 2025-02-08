-- @testpoint: Regress, Function, SQL_Join, 参数化连接树中的可移动条件测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和 int4_tbl；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200);
INSERT INTO int4_tbl VALUES (0), (100), (200);

--step3: 查询数据；expect: 返回 10 行
SELECT b.unique1 FROM
tenk1 a JOIN tenk1 b ON a.unique1 = b.unique2
LEFT JOIN tenk1 c ON a.unique2 = b.unique1 AND c.thousand = a.thousand
JOIN int4_tbl ON b.thousand = f1
RIGHT JOIN int4_tbl i2 ON i2.f1 = b.thousand
ORDER BY 1;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE int4_tbl;