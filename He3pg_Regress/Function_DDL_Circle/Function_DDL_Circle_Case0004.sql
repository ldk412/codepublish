-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例4: 测试 circle 类型的中心点计算。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 查询 circle 的中心点
SELECT '' AS six, center(f1) AS center FROM CIRCLE_TBL;



