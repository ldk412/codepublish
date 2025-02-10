-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例1: 测试 circle 类型的基本插入和查询。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE CIRCLE_TBL (f1 circle);

--Step 2: 插入基本的 circle 数据
INSERT INTO CIRCLE_TBL VALUES ('<(5,1),3>');
INSERT INTO CIRCLE_TBL VALUES ('((1,2),100)');
INSERT INTO CIRCLE_TBL VALUES (' 1 , 3 , 5 ');
INSERT INTO CIRCLE_TBL VALUES (' ( ( 1 , 2 ) , 3 ) ');
INSERT INTO CIRCLE_TBL VALUES (' ( 100 , 200 ) , 10 ');
INSERT INTO CIRCLE_TBL VALUES (' < ( 100 , 1 ) , 115 > ');



