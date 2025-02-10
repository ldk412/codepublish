-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例5: 检查所有文档记录的输入格式。预期结果：成功
--Step1: 设置日期格式为ISO
SET datestyle TO iso;

--Step2: 设置日期格式为YMD
SET datestyle TO ymd;

--Step3: 测试不同日期格式的输入
SELECT date 'January 8, 1999';
SELECT date '1999-01-08';
SELECT date '1999-01-18';


SELECT date '01/02/03';
SELECT date '19990108';
SELECT date '990108';
SELECT date '1999.008';
SELECT date 'J2451187';
SELECT date '99-Jan-08';
SELECT date '1999-Jan-08';
SELECT date '08-Jan-1999';
SELECT date 'Jan-08-1999';

SELECT date '99 Jan 08';
SELECT date '1999 Jan 08';

--Step4: 设置日期格式为DMY
SET datestyle TO dmy;

--Step5: 测试不同日期格式的输入
SELECT date 'January 8, 1999';
SELECT date '1999-01-08';
SELECT date '1999-01-18';
SELECT date '1/8/1999';
SELECT date '18/1/1999';
SELECT date '01/02/03';
SELECT date '19990108';
SELECT date '990108';
SELECT date '1999.008';
SELECT date 'J2451187';
SELECT date 'January 8, 99 BC';



SELECT date '1999-01-08';
SELECT date '08-01-99';
SELECT date '08-01-1999';
SELECT date '01-08-99';
SELECT date '01-08-1999';
SELECT date '1999-08-01';


--Step6: 设置日期格式为MDY
SET datestyle TO mdy;

--Step7: 测试不同日期格式的输入
SELECT date 'January 8, 1999';
SELECT date '1999-01-08';
SELECT date '1999-01-18';
SELECT date '1/8/1999';
SELECT date '1/18/1999';



SELECT date '1999-Jan-08';
SELECT date '08-Jan-99';
SELECT date '08-Jan-1999';
SELECT date 'Jan-08-99';
SELECT date 'Jan-08-1999';




SELECT date '1999 Jan 08';
SELECT date '08 Jan 99';
SELECT date '08 Jan 1999';
SELECT date 'Jan 08 99';
SELECT date 'Jan 08 1999';


SELECT date '1999-01-08';
SELECT date '08-01-99';
SELECT date '08-01-1999';
SELECT date '01-08-99';
SELECT date '01-08-1999';

SELECT date '1999-08-01';



