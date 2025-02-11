-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例12：验证box类型的GiST索引的Index-only扫描
-- 用例描述：验证box类型的GiST索引是否支持Index-only扫描。
create index gist_tbl_box_index on gist_tbl using gist (b);
explain (costs off)
select b from gist_tbl where b <@ box(point(5,5), point(6,6));
-- 预期结果：查询计划显示使用了Index-only扫描。
测试用例13：执行box类型的GiST索引的Index-only扫描

