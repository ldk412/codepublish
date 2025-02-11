-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例7: 测试独立复合类型的创建和使用。预期结果：成功
--Step1: 创建复合类型default_test_row
CREATE TYPE default_test_row AS (f1 text_w_default, f2 int42);

--Step2: 创建返回复合类型的函数
CREATE FUNCTION get_default_test() RETURNS SETOF default_test_row AS '
  SELECT * FROM default_test;
' LANGUAGE SQL;
/
--Step3: 调用函数并查询结果
SELECT * FROM get_default_test();



