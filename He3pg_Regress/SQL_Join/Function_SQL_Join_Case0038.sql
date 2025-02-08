-- @testpoint: Regress, Function, SQL_Join, Bug #3588 的回归测试
-- @owner: sunhuiying 
--step1: 创建临时表 xx 和 yy；expect: 成功
CREATE TEMP TABLE xx (pkxx INT);
CREATE TEMP TABLE yy (pkyy INT, pkxx INT);

--step2: 插入数据；expect: 成功
INSERT INTO xx VALUES (1), (2), (3);
INSERT INTO yy VALUES (101, 1), (201, 2), (301, NULL);

--step3: 执行查询；expect: 返回连接结果
SELECT yy.pkyy AS yy_pkyy, yy.pkxx AS yy_pkxx, yya.pkyy AS yya_pkyy,
       xxa.pkxx AS xxa_pkxx, xxb.pkxx AS xxb_pkxx
FROM yy
LEFT JOIN (SELECT * FROM yy WHERE pkyy = 101) AS yya ON yy.pkyy = yya.pkyy
LEFT JOIN xx xxa ON yya.pkxx = xxa.pkxx
LEFT JOIN xx xxb ON COALESCE(xxa.pkxx, 1) = xxb.pkxx;

--step4: 清理临时表；expect: 成功
DROP TABLE xx;
DROP TABLE yy;

