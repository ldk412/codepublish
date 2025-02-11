-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例10：验证point类型的GiST索引的KNN扫描
-- 用例描述：验证point类型的GiST索引是否支持KNN扫描。
explain (costs off)
select p from gist_tbl where p <@ box(point(0,0), point(0.5, 0.5))
order by p <-> point(0.201, 0.201);
-- 预期结果：查询计划显示使用了KNN扫描。
测试用例11：执行point类型的GiST索引的KNN扫描

