-- @testpoint: Regress, Function, DDL_ABSTIME
-- @owner: wuxiaofeng
drop table if exists ABSTIME_TBL;
create table ABSTIME_TBL (f1 abstime);

-- 插入格式错误的时间值
INSERT INTO ABSTIME_TBL (f1) VALUES ('Feb 35, 1946 10:00:00');
INSERT INTO ABSTIME_TBL (f1) VALUES ('Feb 28, 1984 25:08:10');
INSERT INTO ABSTIME_TBL (f1) VALUES ('bad date format');
INSERT INTO ABSTIME_TBL (f1) VALUES ('Jun 10, 1843');

-- 查询插入的数据
SELECT '' AS eight, * FROM ABSTIME_TBL;

-- 清理环境
drop table ABSTIME_TBL;