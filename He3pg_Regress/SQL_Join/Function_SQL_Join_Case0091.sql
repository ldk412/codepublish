-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用需要提升的表达式
-- @owner: sunhuiying 
--step1: 创建临时表 int4_tbl；expect: 成功
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);

--step3: 查询数据；expect: 返回多行
SELECT * 
FROM (VALUES(1)) x(lb),
LATERAL generate_series(lb, 4) x4;

--step4: 查询数据；expect: 返回多行
SELECT * 
FROM (SELECT f1/1000000000 FROM int4_tbl) x(lb),
LATERAL generate_series(lb, 4) x4;

--step5: 清理临时表；expect: 成功
DROP TABLE int4_tbl;