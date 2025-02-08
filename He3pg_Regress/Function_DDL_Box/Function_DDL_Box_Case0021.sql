-- @testpoint: Regress, Function, DDL_Box
-- @owner: lidiankun

--测试用例21: 测试 box 类型的无效输入处理。预期结果：失败
--Step 1: 创建测试表
DROP TABLE IF EXISTS  BOX_TBL;
CREATE TABLE BOX_TBL (f1 box);

--Step 2: 插入无效的 box 数据
INSERT INTO BOX_TBL (f1) VALUES ('(2.3, 4.5)');
INSERT INTO BOX_TBL (f1) VALUES ('asdfasdf(ad)');



