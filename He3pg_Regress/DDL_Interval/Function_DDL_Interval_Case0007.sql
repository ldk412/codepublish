-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试时间间隔的乘法和除法，成功
DROP TABLE IF EXISTS INTERVAL_MULDIV_TBL;
CREATE TABLE INTERVAL_MULDIV_TBL (span interval);
-- 插入数据，成功
INSERT INTO INTERVAL_MULDIV_TBL (span) VALUES
                                           ('41 mon 12 days 360:00'),
                                           ('-41 mon -12 days +360:00'),
                                           ('-12 days'),
                                           ('9 mon -27 days 12:34:56'),
                                           ('-3 years 482 days 76:54:32.189'),
                                           ('4 mon'),
                                           ('14 mon'),
                                           ('999 mon 999 days');
SELECT span * 0.3 AS product FROM INTERVAL_MULDIV_TBL;
SELECT span * 8.2 AS product FROM INTERVAL_MULDIV_TBL;
SELECT span / 10 AS quotient FROM INTERVAL_MULDIV_TBL;
SELECT span / 100 AS quotient FROM INTERVAL_MULDIV_TBL;
-- 清理数据
DROP TABLE INTERVAL_MULDIV_TBL;