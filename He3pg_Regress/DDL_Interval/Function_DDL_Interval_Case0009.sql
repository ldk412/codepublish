-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试时间间隔的平均值计算，成功
SELECT avg(f1) FROM INTERVAL_TBL;