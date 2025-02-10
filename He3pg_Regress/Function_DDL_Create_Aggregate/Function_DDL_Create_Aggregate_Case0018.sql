-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例18: 测试聚合函数的大小写敏感性（新语法）。预期结果：失败
--Step 1: 创建一个聚合函数，使用大写标识符
-- CREATE AGGREGATE case_agg(float8) (
-- 	"Stype" = internal,
-- 	"Sfunc" = ordered_set_transition,
-- 	"Finalfunc" = percentile_disc_final,
-- 	"Finalfunc_extra" = true,
-- 	"Finalfunc_modify" = read_write,
-- 	"Parallel" = safe
-- );



