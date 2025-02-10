-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试时间间隔的类型转换，成功
SELECT f1, f1::INTERVAL DAY TO MINUTE AS "minutes",
       (f1 + INTERVAL '1 month')::INTERVAL MONTH::INTERVAL YEAR AS "years"
FROM INTERVAL_TBL;