-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例23: 测试调用多态性聚合函数（带多态参数）。预期结果：成功
--Step 1: 使用测试用例21中的表和数据
--Step 2: 调用多态性聚合函数
SELECT f3, myaggp06a(f1) FROM t GROUP BY f3 ORDER BY f3;



