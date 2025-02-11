-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例14：验证circle类型的GiST索引不支持Index-only扫描
-- 用例描述：验证circle类型的GiST索引是否支持Index-only扫描。
create index gist_tbl_multi_index on gist_tbl using gist (p, c);
explain (costs off)
select p, c from gist_tbl
where p <@ box(point(5,5), point(6, 6));
-- 预期结果：查询计划显示不使用Index-only扫描。
测试用例15：执行circle类型的GiST索引查询

