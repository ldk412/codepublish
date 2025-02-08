-- @testpoint: Regress, Function, SQL_Join, 子查询中的条件筛选测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT, tenthous INT, twothousand INT, hundred INT, fivethous INT);

--step2: 插入测试数据；expect: 成功
INSERT INTO tenk1 (unique1, unique2, thousand) VALUES
(1, 10, 100), (2, 20, 200), (3, 30, 300), (4, 40, 400), (5, 50, 500);

--step3: 查询数据；expect: 返回满足条件的行
SELECT count(*) FROM tenk1 a WHERE unique1 IN
  (SELECT unique1 FROM tenk1 b JOIN tenk1 c USING (unique1)
   WHERE b.unique2 = 10);

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;