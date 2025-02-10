-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 查询所有数据，成功
SELECT '' AS ten, * FROM INTERVAL_TBL;

-- 查询不等于特定时间间隔的数据，成功
SELECT '' AS nine, * FROM INTERVAL_TBL WHERE INTERVAL_TBL.f1 <> interval '@ 10 days';

-- 查询小于等于特定时间间隔的数据，成功
SELECT '' AS three, * FROM INTERVAL_TBL WHERE INTERVAL_TBL.f1 <= interval '@ 5 hours';

-- 查询小于特定时间间隔的数据，成功
SELECT '' AS three, * FROM INTERVAL_TBL WHERE INTERVAL_TBL.f1 < interval '@ 1 day';

-- 查询等于特定时间间隔的数据，成功
SELECT '' AS one, * FROM INTERVAL_TBL WHERE INTERVAL_TBL.f1 = interval '@ 34 years';

-- 查询大于等于特定时间间隔的数据，成功
SELECT '' AS five, * FROM INTERVAL_TBL WHERE INTERVAL_TBL.f1 >= interval '@ 1 month';

-- 查询大于特定时间间隔的数据，成功
SELECT '' AS nine, * FROM INTERVAL_TBL WHERE INTERVAL_TBL.f1 > interval '@ 3 seconds ago';

-- 查询两个时间间隔的比较结果，成功
SELECT '' AS fortyfive, r1.*, r2.* FROM INTERVAL_TBL r1, INTERVAL_TBL r2 WHERE r1.f1 > r2.f1 ORDER BY r1.f1, r2.f1;