-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例22: 测试调用多态性聚合函数（带基类型）。预期结果：成功
--Step 1: 使用测试用例21中的表和数据
--Step 2: 调用多态性聚合函数
SELECT f3, myaggp05a(f1) FROM t GROUP BY f3 ORDER BY f3;



