-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例53: 测试多态性函数的默认参数和命名参数（嵌套类型）。预期结果：成功
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS dfunc(a anyelement, b anyelement, flag bool);
CREATE FUNCTION dfunc(a anyelement, b anyelement = null, flag bool = true) RETURNS anyelement AS $$
SELECT CASE WHEN $3 THEN $1 ELSE $2 END;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
SELECT dfunc(a := ROW(1, 'a'::text), b := ROW(2, 'b'::text), flag := false);
SELECT dfunc(a := ROW(1, 'a'::text), flag := true);

