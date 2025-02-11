-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例13：执行box类型的GiST索引的Index-only扫描
-- 用例描述：执行box类型的GiST索引的Index-only扫描查询。
select b from gist_tbl where b <@ box(point(5,5), point(6,6));
-- 预期结果：查询执行成功，返回正确的结果集。
测试用例14：验证circle类型的GiST索引不支持Index-only扫描

