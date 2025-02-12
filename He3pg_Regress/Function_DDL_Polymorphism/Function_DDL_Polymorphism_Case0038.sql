-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例38: 测试多态性函数的命名参数。预期结果：成功
--Step 1: 创建多态性函数
CREATE FUNCTION dfunc(a anyelement, b anyelement = null, flag bool = true) RETURNS anyelement AS $$
SELECT CASE WHEN $3 THEN $1 ELSE $2 END;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
SELECT dfunc(1,2);
SELECT dfunc('a'::text, 'b');
SELECT dfunc(a := 1, b := 2);
SELECT dfunc(a := 'a'::text, b := 'b');
SELECT dfunc(a := 'a'::text, b := 'b', flag := false);
DROP  FUNCTION IF EXISTS dfunc(a anyelement, ANYARRAY, flag bool);



