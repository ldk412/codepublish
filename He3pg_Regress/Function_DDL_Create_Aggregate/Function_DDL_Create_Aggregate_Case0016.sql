-- @testpoint: Regress, Function, DDL_Create_Aggregate
-- @owner: lidiankun

--测试用例16: 测试聚合函数的返回类型不匹配。预期结果：失败
--Step 1: 创建一个聚合函数，指定返回类型不匹配
CREATE FUNCTION float8mi_int(float8, float8) RETURNS int AS
$$ SELECT CAST($1 - $2 AS INT); $$
LANGUAGE SQL;

-- CREATE AGGREGATE wrongreturntype (float8) (
--     stype = float8,
--     sfunc = float8pl,
--     mstype = float8,
--     msfunc = float8pl,
--     minvfunc = float8mi_int
-- );



