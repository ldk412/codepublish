-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例51: 测试多态性函数的默认参数和命名参数（数组类型）。预期结果：失败
--Step 1: 创建多态性函数
DROP  FUNCTION IF EXISTS dfunc(a anyarray, b anyarray , flag bool );
CREATE FUNCTION dfunc(a anyarray, b anyarray, flag bool) RETURNS anyarray AS $$
SELECT CASE WHEN $3 THEN $1 ELSE $2 END;
$$ LANGUAGE sql;
/
--Step 2: 测试函数
--SELECT dfunc(ARRAY[1, 2], ARRAY[3, 4], false);



