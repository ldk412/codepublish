-- @testpoint: Regress, Function, SQL_Join, 验证INNER JOIN USING子句
-- @owner: sunhuiying 
-- step1：创建关联测试表
CREATE TABLE J1_TBL (i integer primary key, t text);
CREATE TABLE J2_TBL (i integer references J1_TBL(i), k integer);
INSERT INTO J1_TBL VALUES (1,'one'),(2,'two'),(3,'three');
INSERT INTO J2_TBL VALUES (1,-1),(2,2),(3,-3);

-- step2：验证USING合并公共列
SELECT '' AS "xxx", * FROM J1_TBL INNER JOIN J2_TBL USING (i);  -- expect: 3行数据，单列i显示

-- step3：验证NATURAL JOIN自动匹配
SELECT '' AS "xxx", * FROM J1_TBL NATURAL JOIN J2_TBL;  -- expect: 3行数据，自动匹配i列

-- step4：清理环境
DROP TABLE J2_TBL, J1_TBL;

 
