-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例24: 测试 circle 类型的中心点和半径计算（边界情况）。预期结果：成功
--Step 1: 使用测试用例20中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例20中的表）

--Step 2: 查询中心点和半径
SELECT '' AS six, center(f1) AS center, radius(f1) AS radius FROM CIRCLE_TBL;



