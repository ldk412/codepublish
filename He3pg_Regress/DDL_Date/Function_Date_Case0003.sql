-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 设置日期风格为ISO，成功
SET datestyle TO iso;

-- 测试不同格式的日期输入，成功

SELECT date '1999-01-08';
SELECT date '1999-01-18';
SELECT date '01/02/03';
SELECT date '19990108';
SELECT date '990108';
SELECT date '1999.008';
SELECT date 'J2451187';
