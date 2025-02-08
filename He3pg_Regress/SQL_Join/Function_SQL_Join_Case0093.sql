-- @testpoint: Regress, Function, SQL_Join, LATERAL 引用嵌套的 PlaceHolderVars
-- @owner: sunhuiying 
--step1: 创建临时表 int8_tbl 和 int4_tbl；expect: 成功
CREATE TEMP TABLE int8_tbl (q1 BIGINT, q2 BIGINT);
CREATE TEMP TABLE int4_tbl (f1 INT);

--step2: 插入数据；expect: 成功
INSERT INTO int8_tbl VALUES (-4567890123456789, NULL), (123, NULL), (456, NULL), (4567890123456789, 1);
INSERT INTO int4_tbl VALUES (0), (123), (44), (2);

--step3: 查询数据；expect: 返回多行
SELECT c.*, a.*, ss1.q1, ss2.q1, ss3.* 
FROM int8_tbl c 
LEFT JOIN (
    int8_tbl a 
    LEFT JOIN (
        SELECT q1, COALESCE(q2, f1) AS x 
        FROM int8_tbl b, int4_tbl b2
        WHERE q1 < f1
    ) ss1 
    ON a.q2 = ss1.q1
    CROSS JOIN LATERAL (
        SELECT q1, COALESCE(ss1.x, q2) AS y 
        FROM int8_tbl d
    ) ss2
) ON c.q2 = ss2.q1,
LATERAL (SELECT * FROM int4_tbl i WHERE ss2.y > f1) ss3;

--step4: 清理临时表；expect: 成功
DROP TABLE int8_tbl;
DROP TABLE int4_tbl;