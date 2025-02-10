-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例8: 测试 circle 类型的直径过滤。预期结果：成功
--Step 1: 使用测试用例1中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例1中的表）

--Step 2: 查询直径大于等于 10 的 circle
SELECT '' AS four, f1 FROM CIRCLE_TBL WHERE diameter(f1) >= 10;



