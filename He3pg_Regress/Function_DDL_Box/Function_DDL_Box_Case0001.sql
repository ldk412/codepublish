-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例1: 测试 box 类型的基本插入和查询。预期结果：成功
--Step 1: 创建测试表
CREATE TABLE BOX_TBL (f1 box);

--Step 2: 插入基本的 box 数据
INSERT INTO BOX_TBL (f1) VALUES ('(2.0,2.0,0.0,0.0)');
INSERT INTO BOX_TBL (f1) VALUES ('(1.0,1.0,3.0,3.0)');

--Step 3: 查询插入的数据
SELECT '' AS four, * FROM BOX_TBL;


