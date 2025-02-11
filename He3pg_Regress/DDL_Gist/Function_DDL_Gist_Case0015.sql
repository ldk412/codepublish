-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例15：执行circle类型的GiST索引查询
-- 用例描述：执行circle类型的GiST索引查询。
select b, p from gist_tbl
where b <@ box(point(4.5, 4.5), point(5.5, 5.5))
and p <@ box(point(5,5), point(6, 6));
-- 预期结果：查询执行成功，返回正确的结果集。
测试用例16：清理测试环境

