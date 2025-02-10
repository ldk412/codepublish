-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例36: 测试多态性函数的变长参数。预期结果：成功
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS myleast(ANYARRAY);
CREATE FUNCTION myleast(variadic anyarray) RETURNS anyelement AS $$
SELECT min($1[i]) FROM generate_subscripts($1,1) g(i)
$$ LANGUAGE sql IMMUTABLE STRICT;
/
--Step 2: 测试函数
SELECT myleast(10, 1, 20, 33);
SELECT myleast(1.1, 0.22, 0.55);
SELECT myleast('z'::text);
-- SELECT myleast(); -- fail
DROP  FUNCTION IF EXISTS myleast(ANYARRAY);



