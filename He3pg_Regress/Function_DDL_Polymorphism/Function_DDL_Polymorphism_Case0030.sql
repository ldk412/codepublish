-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例30: 测试多态性聚合函数的复杂逻辑。预期结果：成功
--Step 1: 创建多态性聚合函数
CREATE FUNCTION add_group(grp anyarray, ad anyelement, size integer) RETURNS anyarray AS $$
BEGIN
  IF grp IS NULL THEN
    RETURN ARRAY[ad];
  END IF;
  IF array_upper(grp, 1) < size THEN
    RETURN grp || ad;
  END IF;
  RETURN grp;
END;
$$ LANGUAGE plpgsql IMMUTABLE;
/
CREATE AGGREGATE build_group(anyelement, integer) (
  SFUNC = add_group,
  STYPE = anyarray
);
/
--Step 2: 测试聚合函数
SELECT build_group(1, 3) FROM int8_tbl;



