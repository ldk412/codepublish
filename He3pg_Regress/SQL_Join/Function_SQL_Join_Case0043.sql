-- @testpoint: Regress, Function, SQL_Join, OR 条件的索引处理测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, ten INT, tenthous INT, hundred INT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (42, 4200, 2, 1000, 3);

--step3: 查询数据；expect: 返回 0 行
SELECT a.unique2, a.ten, b.tenthous, b.unique2, b.hundred
FROM tenk1 a LEFT JOIN tenk1 b ON a.unique2 = b.tenthous
WHERE a.unique1 = 42 AND
      ((b.unique2 IS NULL AND a.ten = 2) OR b.hundred = 3);

--step4: 清理临时表；expect: 成功
DROP TABLE tenk1;