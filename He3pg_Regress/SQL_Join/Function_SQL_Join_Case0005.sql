-- @testpoint: Regress, Function, SQL_Join, 验证复杂JOIN条件
-- @owner: sunhuiying
-- step1：创建数值测试表
CREATE TABLE J1_TBL (i integer);
CREATE TABLE J2_TBL (i integer);
INSERT INTO J1_TBL VALUES (1),(NULL);
INSERT INTO J2_TBL VALUES (NULL),(2);
CREATE TABLE int4_tbl (f1 int);
INSERT INTO int4_tbl VALUES (0),(123456);

-- step2：验证非等值JOIN
SELECT '' AS "xxx", *
FROM J1_TBL JOIN J2_TBL ON (J1_TBL.i <= J2_TBL.i);  -- expect: 匹配i<=i的所有组合

-- step3：验证带条件的OUTER JOIN
SELECT '' AS "xxx", *
FROM J1_TBL LEFT JOIN J2_TBL USING (i)
WHERE (i = 1);  -- expect: 空结果集

-- step4：清理环境
DROP TABLE int4_tbl;
DROP TABLE J1_TBL, J2_TBL;