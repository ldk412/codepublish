-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例44: 测试SQL函数在域约束中的应用。预期结果：成功
--Step1: 创建SQL函数
CREATE FUNCTION sql_is_distinct_from(anyelement, anyelement) RETURNS BOOLEAN LANGUAGE SQL AS 'SELECT $1 IS DISTINCT FROM $2 LIMIT 1';

--Step2: 创建域
CREATE DOMAIN inotnull INT CHECK (sql_is_distinct_from(VALUE, NULL));

--Step3: 测试显式强制转换
SELECT 1::inotnull; -- 成功
SELECT NULL::inotnull; -- 失败，违反约束



