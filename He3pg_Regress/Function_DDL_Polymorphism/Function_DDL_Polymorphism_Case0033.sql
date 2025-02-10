-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例33: 测试多态性函数的默认参数。预期结果：成功
--Step 1: 创建多态性函数
CREATE FUNCTION dfunc(a int = 1, int = 2) RETURNS int AS $$
SELECT $1 + $2;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
SELECT dfunc(10);
SELECT dfunc(10, 20);
-- SELECT dfunc(10, 20, 30);  -- fail



