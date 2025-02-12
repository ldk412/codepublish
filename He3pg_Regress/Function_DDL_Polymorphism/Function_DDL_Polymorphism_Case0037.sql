-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例37: 测试多态性函数的混合参数。预期结果：成功
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS concat(text, ANYARRAY);
CREATE FUNCTION concat(text, variadic anyarray) RETURNS text AS $$
SELECT array_to_string($2, $1);
$$ LANGUAGE sql IMMUTABLE STRICT;
/
--Step 2: 测试函数
SELECT concat('%', 1, 2, 3, 4, 5);
SELECT concat('|', 'a'::text, 'b', 'c');
SELECT concat('|', variadic array[1,2,33]);
SELECT concat('|', variadic array[]::int[]);
DROP  FUNCTION IF EXISTS concat(text, ANYARRAY);



