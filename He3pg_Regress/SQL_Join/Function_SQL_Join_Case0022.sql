-- @testpoint: Regress, Function, SQL_Join, 外部连接底层空 FROM 测试
-- @owner: sunhuiying 
--step1: 创建临时表 int8_tbl 和 ss；expect: 成功
CREATE TEMP TABLE int8_tbl (q1 INT, q2 INT);
CREATE TEMP TABLE ss (x INT);

--step2: 插入测试数据；expect: 成功
INSERT INTO int8_tbl VALUES (10, 100), (20, 200), (30, 300);
INSERT INTO ss (x) VALUES (123);

--step3: 查询数据；expect: 返回连接结果
SELECT * FROM int8_tbl i1 LEFT JOIN (int8_tbl i2 JOIN ss ON i2.q1 = x) ON i1.q2 = i2.q2
ORDER BY 1, 2;

--step4: 清理临时表；expect: 成功
DROP TABLE int8_tbl;
DROP TABLE ss;