-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例17: 测试聚合函数的大小写敏感性。预期结果：失败
--Step 1: 创建一个聚合函数，使用大写标识符
-- CREATE AGGREGATE case_agg ( -- old syntax
-- 	"Sfunc1" = int4pl,
-- 	"Basetype" = int4,
-- 	"Stype1" = int4,
-- 	"Initcond1" = '0',
-- 	"Parallel" = safe
-- );



