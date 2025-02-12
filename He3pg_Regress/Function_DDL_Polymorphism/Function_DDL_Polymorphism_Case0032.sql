-- @testpoint: Regress, Function, DDL_Polymorphism
-- @owner: lidiankun

--测试用例32: 测试多态性函数的类型解析。预期结果：成功
--Step 1: 测试多态性函数
SELECT pg_typeof(null);           -- unknown
SELECT pg_typeof(0);              -- integer
SELECT pg_typeof(0.0);            -- numeric
SELECT pg_typeof(1+1 = 2);        -- boolean
SELECT pg_typeof('x');            -- unknown
SELECT pg_typeof('' || '');       -- text
SELECT pg_typeof(pg_typeof(0));   -- regtype
SELECT pg_typeof(array[1.2,55.5]); -- numeric[]



