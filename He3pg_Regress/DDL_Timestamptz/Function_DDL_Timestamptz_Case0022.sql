-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例22：测试make_timestamptz函数，预期成功
SET TimeZone to 'America/New_York';

SELECT make_timestamptz(1973, 07, 15, 08, 15, 55.33);
SELECT make_timestamptz(1973, 07, 15, 08, 15, 55.33, '+2');
SELECT make_timestamptz(1973, 07, 15, 08, 15, 55.33, '-2');

WITH tzs (tz) AS (VALUES
    ('+1'), ('+1:'), ('+1:0'), ('+100'), ('+1:00'), ('+01:00'),
    ('+10'), ('+1000'), ('+10:'), ('+10:0'), ('+10:00'), ('+10:00:'),
    ('+10:00:1'), ('+10:00:01'))
     SELECT make_timestamptz(2010, 2, 27, 3, 45, 00, tz), tz FROM tzs;

-- 预期失败：无效的时区偏移
-- SELECT make_timestamptz(1973, 07, 15, 08, 15, 55.33, '2');
-- 预期失败：时区偏移超出范围
-- SELECT make_timestamptz(2014, 12, 10, 10, 10, 10, '+16');
-- 预期失败：时区偏移超出范围
-- SELECT make_timestamptz(2014, 12, 10, 10, 10, 10, '-16');

-- 预期成功
SELECT make_timestamptz(1973, 07, 15, 08, 15, 55.33, '+2') = '1973-07-15 08:15:55.33+02'::timestamptz;

-- 预期成功
SELECT make_timestamptz(2014, 12, 10, 0, 0, 0, 'Europe/Prague') = timestamptz '2014-12-10 00:00:00 Europe/Prague';
SELECT make_timestamptz(2014, 12, 10, 0, 0, 0, 'Europe/Prague') AT TIME ZONE 'UTC';
SELECT make_timestamptz(1846, 12, 10, 0, 0, 0, 'Asia/Manila') AT TIME ZONE 'UTC';
SELECT make_timestamptz(1881, 12, 10, 0, 0, 0, 'Europe/Paris') AT TIME ZONE 'UTC';
-- 预期失败：无效的时区名称
-- SELECT make_timestamptz(1910, 12, 24, 0, 0, 0, 'Nehwon/Lankhmar');

RESET TimeZone;
