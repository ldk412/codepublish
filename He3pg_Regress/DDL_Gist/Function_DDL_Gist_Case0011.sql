-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例11：执行point类型的GiST索引的KNN扫描
-- 用例描述：执行point类型的GiST索引的KNN扫描查询。
select p from gist_tbl where p <@ box(point(0,0), point(0.5, 0.5))
order by p <-> point(0.201, 0.201);
-- 预期结果：查询执行成功，返回正确的结果集。
测试用例12：验证box类型的GiST索引的Index-only扫描

