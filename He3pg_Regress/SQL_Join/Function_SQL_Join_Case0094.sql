-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用错误处理
-- @owner: sunhuiying 
--step1: 创建临时表 int4_tbl；expect: 成功
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);

--step3: 查询数据；expect: 报错 "column f1 does not exist"
SELECT f1, g 
FROM int4_tbl a, (SELECT f1 AS g) ss;

--step4: 清理临时表；expect: 成功
DROP TABLE int4_tbl;