-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例7: 测试布尔值的组合逻辑运算。预期结果：成功
--Step 1: 测试复杂的AND和OR组合逻辑
SELECT (bool 't' AND bool 'f') OR bool 't' AS true;
SELECT (bool 'f' OR bool 't') AND bool 'f' AS false;
SELECT (bool 't' AND bool 't') OR bool 'f' AS true;
SELECT (bool 'f' OR bool 'f') AND bool 't' AS false;



