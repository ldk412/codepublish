-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 插入格式错误的时间间隔，预期失败
-- INSERT INTO INTERVAL_TBL (f1) VALUES ('badly formatted interval'); -- [22007] ERROR: invalid input syntax for type interval

-- 插入不存在的时间单位，预期失败
-- INSERT INTO INTERVAL_TBL (f1) VALUES ('@ 30 eons ago'); -- [22007] ERROR: invalid input syntax for type interval