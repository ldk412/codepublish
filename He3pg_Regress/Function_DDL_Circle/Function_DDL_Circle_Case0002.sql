-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例2: 测试 circle 类型的无效输入处理。预期结果：失败
--Step 1: 使用测试用例1中的表
--（无需重复创建表，直接使用测试用例1中的表）

--Step 2: 插入无效的 circle 数据
--INSERT INTO CIRCLE_TBL VALUES ('<(-100,0),-100>'); -- 负半径
--INSERT INTO CIRCLE_TBL VALUES ('1abc,3,5'); -- 非法格式
--INSERT INTO CIRCLE_TBL VALUES ('(3,(1,2),3)'); -- 非法格式



