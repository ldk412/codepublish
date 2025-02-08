-- @testpoint: Regress, Function, SQL_Join, JOIN 条件中的 OR 测试 (变体)
-- @owner: sunhuiying

--step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, ten INT, hundred INT);
--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 2, 1000, 10, 100), (2, 3, 2000, 20, 200), (3, 4, 3000, 30, 300);
--step3: 查询数据；
SELECT * FROM tenk1 a JOIN tenk1 b ON
(a.unique1 = 1 AND b.unique1 = 2) OR ((a.unique2 = 3 OR a.unique2 = 7) AND b.hundred = 100);

-step4: 清理临时表；expect: 成功
DROP TABLE tenk1;