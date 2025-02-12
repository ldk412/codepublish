-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例5: 测试域在UNION/CASE/COALESCE中的类型解析。预期结果：失败
--Step1: 测试COALESCE
SELECT COALESCE(4::domainint4, 7) IS OF (INT4) AS t;
SELECT COALESCE(4::domainint4, 7) IS OF (domainint4) AS f;
SELECT COALESCE(4::domainint4, 7::domainint4) IS OF (domainint4) AS t;



