-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例20: 测试 circle 类型的无效输入处理（负半径）。预期结果：失败
--Step 1: 创建测试表
CREATE TABLE CIRCLE_TBL (f1 circle);

--Step 2: 插入负半径的 circle 数据
--INSERT INTO CIRCLE_TBL VALUES ('<(-100,0),-100>');



