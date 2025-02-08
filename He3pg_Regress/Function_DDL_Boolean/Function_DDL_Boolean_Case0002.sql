-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例2: 测试布尔值在表中的存储和查询。预期结果：成功
--Step 1: 创建表并插入布尔值
CREATE TABLE BOOLTBL1 (f1 bool);
INSERT INTO BOOLTBL1 (f1) VALUES (bool 't');
INSERT INTO BOOLTBL1 (f1) VALUES (bool 'True');
INSERT INTO BOOLTBL1 (f1) VALUES (bool 'true');

--Step 2: 查询表中的布尔值
SELECT '' AS t_3, BOOLTBL1.* FROM BOOLTBL1;

--Step 3: 测试布尔值的比较和过滤
SELECT '' AS t_3, BOOLTBL1.*
   FROM BOOLTBL1
   WHERE f1 = bool 'true';

SELECT '' AS t_3, BOOLTBL1.*
   FROM BOOLTBL1
   WHERE f1 <> bool 'false';

SELECT '' AS zero, BOOLTBL1.*
   FROM BOOLTBL1
   WHERE booleq(bool 'false', f1);

--Step 4: 插入false值并查询
INSERT INTO BOOLTBL1 (f1) VALUES (bool 'f');
SELECT '' AS f_1, BOOLTBL1.*
   FROM BOOLTBL1
   WHERE f1 = bool 'false';

