-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例8: 测试布尔值与NULL的组合逻辑。预期结果：成功
--Step 1: 测试布尔值与NULL的AND和OR运算
SELECT (bool 't' AND NULL) AS null;
SELECT (bool 'f' OR NULL) AS null;
SELECT (bool 't' OR NULL) AS true;
SELECT (bool 'f' AND NULL) AS false;


