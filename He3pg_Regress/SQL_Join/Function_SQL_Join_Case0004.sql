-- @testpoint: Regress, Function, SQL_Join, 验证OUTER JOIN的NULL处理
-- @owner: sunhuiying 
-- step1：创建含NULL测试表
CREATE TABLE J1_TBL (i integer);
CREATE TABLE J2_TBL (i integer);
INSERT INTO J1_TBL VALUES (1),(NULL);
INSERT INTO J2_TBL VALUES (NULL),(2);

-- step2：验证LEFT JOIN保留左表NULL
SELECT '' AS "xxx", * FROM J1_TBL LEFT JOIN J2_TBL USING (i);  -- expect: 成功

-- step3：验证FULL JOIN保留双侧NULL
SELECT '' AS "xxx", * FROM J1_TBL FULL JOIN J2_TBL USING (i);  -- expect: 成功

-- step4：清理环境
DROP TABLE J1_TBL, J2_TBL;

 
--