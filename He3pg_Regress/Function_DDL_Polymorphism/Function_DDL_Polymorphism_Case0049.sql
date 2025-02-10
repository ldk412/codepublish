-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例49: 测试多态性函数的默认参数和变长参数。预期结果：失败
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS dfunca (anyelement, variadic anyarray, flag bool);
-- CREATE FUNCTION dfunc(a anyelement,  variadic anyarray, flag bool = true) RETURNS anyelement AS $$
-- SELECT CASE WHEN $3 THEN $1 ELSE $2[1] END;
-- $$ LANGUAGE sql;

--Step 2: 测试函数
-- SELECT dfunc('a'::text, ARRAY['b'::text, 'c'::text], flag := false);
-- SELECT dfunc('a'::text, ARRAY[1, 2], flag := true);



