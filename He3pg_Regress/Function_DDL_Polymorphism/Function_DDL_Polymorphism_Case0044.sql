-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例44: 测试多态性函数的命名参数和默认值。预期结果：成功
--Step 1: 创建多态性函数
CREATE FUNCTION dfunc(a anyelement, b anyelement = null, flag bool = true) RETURNS anyelement AS $$
SELECT CASE WHEN $3 THEN $1 ELSE $2 END;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
SELECT dfunc(a =>-1);
SELECT dfunc(a =>+1);
SELECT dfunc(a =>/**/1);
SELECT dfunc(a =>--comment to be removed by psql
  1);
DROP  FUNCTION IF EXISTS dfunc(a anyelement, b anyelement, flag bool);



