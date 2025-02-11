-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例9：执行point类型的GiST索引的Index-only扫描
-- 用例描述：执行point类型的GiST索引的Index-only扫描查询。
select p from gist_tbl where p <@ box(point(0,0), point(0.5, 0.5));
-- 预期结果：查询执行成功，返回正确的结果集。
测试用例10：验证point类型的GiST索引的KNN扫描

