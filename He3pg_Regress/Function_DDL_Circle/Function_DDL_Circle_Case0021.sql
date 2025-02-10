-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例21: 测试 circle 类型的无效输入处理（非法格式）。预期结果：失败
--Step 1: 使用测试用例20中的表
--（无需重复创建表，直接使用测试用例20中的表）

--Step 2: 插入非法格式的 circle 数据
--INSERT INTO CIRCLE_TBL VALUES ('1abc,3,5');
--INSERT INTO CIRCLE_TBL VALUES ('(3,(1,2),3)');



