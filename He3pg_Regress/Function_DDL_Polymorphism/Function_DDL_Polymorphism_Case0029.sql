-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例29: 测试多态性聚合函数。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE OR REPLACE FUNCTION array_cat_accum_sfunc(anyarray, anyarray)
    RETURNS anyarray AS $$
BEGIN
    RETURN array_cat($1, $2);
END;
$$ LANGUAGE plpgsql IMMUTABLE;

CREATE AGGREGATE array_cat_accum (anyarray) (
    SFUNC = array_cat_accum_sfunc,
    STYPE = anyarray,
    INITCOND = '{}'
);
/
--Step 2: 测试聚合函数
SELECT array_cat_accum(i)
FROM (VALUES (ARRAY[1,2]), (ARRAY[3,4])) AS t(i);




