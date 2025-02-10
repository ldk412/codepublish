-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin
-- 创建临时表 INTERVAL_TBL_OF，成功
DROP TABLE IF EXISTS INTERVAL_TBL_OF;
CREATE TEMP TABLE INTERVAL_TBL_OF (f1 interval);

-- 插入大时间间隔数据，成功
INSERT INTO INTERVAL_TBL_OF (f1) VALUES
  ('2147483647 days 2147483647 months'),
  ('2147483647 days -2147483648 months'),
  ('1 year'),
  ('-2147483648 days 2147483647 months'),
  ('-2147483648 days -2147483648 months');

-- 插入超出范围的时间间隔数据，预期失败
-- INSERT INTO INTERVAL_TBL_OF (f1) VALUES ('2147483648 days'); -- [22003] ERROR: interval out of range
-- INSERT INTO INTERVAL_TBL_OF (f1) VALUES ('-2147483649 days'); -- [22003] ERROR: interval out of range
-- INSERT INTO INTERVAL_TBL_OF (f1) VALUES ('2147483647 years'); -- [22003] ERROR: interval out of range
-- INSERT INTO INTERVAL_TBL_OF (f1) VALUES ('-2147483648 years'); -- [22003] ERROR: interval out of range