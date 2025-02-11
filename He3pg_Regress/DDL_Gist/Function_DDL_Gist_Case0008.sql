-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例8：验证point类型的GiST索引的Index-only扫描
-- 用例描述：验证point类型的GiST索引是否支持Index-only扫描。
create index gist_tbl_point_index on gist_tbl using gist (p);
explain (costs off)
select p from gist_tbl where p <@ box(point(0,0), point(0.5, 0.5));
-- 预期结果：查询计划显示使用了Index-only扫描。
测试用例9：执行point类型的GiST索引的Index-only扫描

