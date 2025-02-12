-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例35: 测试多态性函数的隐式类型转换。预期结果：成功
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS dfunc(a integer, integer);
CREATE FUNCTION dfunc(a int DEFAULT 1.0, int DEFAULT '-1') RETURNS int AS $$
SELECT $1 + $2;
$$ LANGUAGE sql;
/
DROP  FUNCTION IF EXISTS dfunc(a text, b text);
CREATE FUNCTION dfunc(a text DEFAULT 'Hello', b text DEFAULT 'World') RETURNS text AS $$
SELECT $1 || ', ' || $2;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
SELECT dfunc('Hi');
SELECT dfunc('Hi', 'City');
SELECT dfunc(0);
SELECT dfunc(10, 20);
DROP  FUNCTION IF EXISTS dfunc(a text, b text);
DROP  FUNCTION IF EXISTS dfunc(a integer, integer);

