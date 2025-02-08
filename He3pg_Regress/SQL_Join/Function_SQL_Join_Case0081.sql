-- @testpoint: Regress, Function, SQL_Join, 合并连接测试
-- @owner: sunhuiying 
--step1: 创建临时表 int8_tbl；expect: 成功
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);

--step2: 插入数据；expect: 成功
INSERT INTO int8_tbl VALUES (-4567890123456789, NULL), (123, NULL), (456, NULL), (4567890123456789, 1);

--step3: 查询数据；expect: 返回 10 行
SELECT a.q2, b.q1
FROM int8_tbl a
LEFT JOIN int8_tbl b ON a.q2 = COALESCE(b.q1, 1)
WHERE COALESCE(b.q1, 1) > 0;

--step4: 清理临时表；expect: 成功
DROP TABLE int8_tbl;