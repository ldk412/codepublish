-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例14: 测试日期比较。预期结果：成功
--Step1: 测试等于
SELECT '2024-01-01'::date = '2024-01-01'::date AS "Equal";

--Step2: 测试不等于
SELECT '2024-01-01'::date <> '2024-01-02'::date AS "Not Equal";

--Step3: 测试大于
SELECT '2024-01-02'::date > '2024-01-01'::date AS "Greater Than";

--Step4: 测试小于
SELECT '2024-01-01'::date < '2024-01-02'::date AS "Less Than";




