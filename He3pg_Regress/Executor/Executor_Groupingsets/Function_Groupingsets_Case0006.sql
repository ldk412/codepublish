-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 创建函数 gstest_data，预期成功
DROP FUNCTION IF EXISTS gstest_data;
CREATE FUNCTION gstest_data(v INTEGER, OUT a INTEGER, OUT b INTEGER)
RETURNS SETOF RECORD
AS $f$
BEGIN
  RETURN QUERY SELECT v, i FROM generate_series(1, 3) i;
END;
$f$ LANGUAGE plpgsql;