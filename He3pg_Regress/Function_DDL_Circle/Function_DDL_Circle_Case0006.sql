-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例6: 测试 circle 类型的直径计算。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 查询 circle 的直径
SELECT '' AS six, diameter(f1) AS diameter FROM CIRCLE_TBL;



