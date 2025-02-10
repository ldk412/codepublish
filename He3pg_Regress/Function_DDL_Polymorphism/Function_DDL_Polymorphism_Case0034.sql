-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例34: 测试多态性函数的命名参数。预期结果：成功
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS dfunc(a integer, integer);
CREATE FUNCTION dfunc(a int = 1, out sum int, b int = 2) AS $$
SELECT $1 + $2;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
SELECT dfunc(a := 10, b := 20);


