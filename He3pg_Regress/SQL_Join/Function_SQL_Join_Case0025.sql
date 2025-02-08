-- @testpoint: Regress, Function, SQL_Join, 冗余排序键测试
-- @owner: sunhuiying
--step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (thousand INT, twothousand INT, fivethous INT, unique2 INT);

--step2: 插入测试数据；expect: 成功
INSERT INTO tenk1 (thousand, twothousand, fivethous, unique2) VALUES
(1000, 2000, 5000, 100), (2000, 4000, 10000, 200), (3000, 6000, 15000, 300);

--step3: 查询数据；expect: 返回连接结果
SELECT count(*) FROM
  (SELECT * FROM tenk1 x ORDER BY x.thousand, x.twothousand, x.fivethous) x
  LEFT JOIN
  (SELECT * FROM tenk1 y ORDER BY y.unique2) y
  ON x.thousand = y.unique2 AND x.twothousand = y.unique2 AND x.fivethous = y.unique2;

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;