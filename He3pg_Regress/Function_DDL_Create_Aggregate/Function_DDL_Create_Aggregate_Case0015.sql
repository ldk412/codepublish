-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例15: 测试聚合函数的非严格逆函数。预期结果：失败
--Step 1: 创建一个聚合函数，指定非严格逆函数
CREATE FUNCTION float8mi_n(float8, float8) RETURNS float8 AS
$$ SELECT $1 - $2; $$
LANGUAGE SQL;

-- CREATE AGGREGATE invalidsumdouble (float8) (
--     stype = float8,
--     sfunc = float8pl,
--     mstype = float8,
--     msfunc = float8pl,
--     minvfunc = float8mi_n
-- );



