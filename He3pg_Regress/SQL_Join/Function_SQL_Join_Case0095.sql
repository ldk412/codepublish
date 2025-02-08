-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用在 UPDATE 和 DELETE 中
-- @owner: sunhuiying 
--step1: 创建临时表 xx1 和 int4_tbl；expect: 成功
CREATE TEMP TABLE xx1 (x1 INT, x2 INT);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO xx1 VALUES (1, -1), (2, -2), (3, -3);
INSERT INTO int4_tbl VALUES (1);

--step3: 更新数据；expect: 报错 "invalid reference to FROM-clause entry for table xx1"
UPDATE xx1 
SET x2 = f1 
FROM LATERAL (SELECT f1 FROM int4_tbl WHERE f1 = x1) ss;

--step4: 清理临时表；expect: 成功
DROP TABLE xx1;
DROP TABLE int4_tbl;