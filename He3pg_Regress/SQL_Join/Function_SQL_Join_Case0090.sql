-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用连接别名变量
-- @owner: sunhuiying 
--step1: 创建临时表 int4_tbl；expect: 成功
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);

--step3: 查询数据；expect: 返回 1 行
SELECT * 
FROM (SELECT f1/2 AS x FROM int4_tbl) ss1 
JOIN int4_tbl i4 ON x = f1,
LATERAL (SELECT x) ss2(y);

--step4: 查询数据；expect: 返回多行
SELECT * 
FROM (SELECT f1 AS x FROM int4_tbl) ss1 
JOIN int4_tbl i4 ON x = f1,
LATERAL (VALUES(x)) ss2(y);

--step5: 清理临时表；expect: 成功
DROP TABLE int4_tbl;