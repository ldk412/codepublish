-- @testpoint: Regress, Function, SQL_Join, FULL JOIN 的 ON TRUE 和 ON FALSE 测试
-- @owner: sunhuiying 
--step1: 创建临时表 int4_tbl；expect: 成功
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int4_tbl VALUES (0), (123456), (-123456), (2147483647), (-2147483647);

--step3: 执行 FULL JOIN ON TRUE 查询；expect: 返回 25 行
SELECT * FROM int4_tbl a FULL JOIN int4_tbl b ON TRUE;

--step4: 执行 FULL JOIN ON FALSE 查询；expect: 返回 10 行
SELECT * FROM int4_tbl a FULL JOIN int4_tbl b ON FALSE;

--step5: 清理临时表；expect: 成功
DROP TABLE int4_tbl;