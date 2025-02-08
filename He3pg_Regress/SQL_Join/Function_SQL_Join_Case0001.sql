-- @testpoint: Regress, Function, SQL_Join, 验证CORRELATION NAMES别名的正确使用
-- @owner: sunhuiying 
-- step1：创建测试表
DROP TABLE IF EXISTS J1_TBL, J2_TBL;
CREATE TABLE J1_TBL (i integer, j integer, t text);
CREATE TABLE J2_TBL (i integer, k integer);

-- step2：插入测试数据
INSERT INTO J1_TBL VALUES 
(1,4,'one'),(2,3,'two'),(3,2,'three'),(4,1,'four'),
(5,0,'five'),(6,6,'six'),(7,7,'seven'),(8,8,'eight'),
(0,NULL,'zero'),(NULL,NULL,'null'),(NULL,0,'zero');
INSERT INTO J2_TBL VALUES 
(1,-1),(2,2),(3,-3),(2,4),(5,-5),(5,-5),(0,NULL),(NULL,NULL),(NULL,0);

-- step3：验证表别名基础查询
SELECT '' AS "xxx", * FROM J1_TBL AS tx;  -- expect: 11行数据，显示完整表结构

-- step4：验证列重命名语法
SELECT '' AS "xxx", * FROM J1_TBL t1 (a, b, c);  -- expect: 11行数据，列名显示为a,b,c

-- step5：清理环境
DROP TABLE J1_TBL, J2_TBL;

 
--