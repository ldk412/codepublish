-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建复合类型 default_test_row，成功
CREATE TYPE default_test_row AS (f1 text_w_default, f2 int42);

-- 创建函数 get_default_test，成功
CREATE FUNCTION get_default_test() RETURNS SETOF default_test_row AS '
  SELECT * FROM default_test;
' LANGUAGE SQL;

-- 查询函数 get_default_test 的结果，成功
SELECT * FROM get_default_test();
-- 输出：
--   f1   | f2 
-- -------+----
--  zippo | 42
-- (1 row)