-- @testpoint: Regress, Function, DDL_ABSTIME
-- @owner: wuxiaofeng
drop table if exists ABSTIME_TBL;
create table ABSTIME_TBL (f1 abstime);

INSERT INTO ABSTIME_TBL (f1) VALUES ('Jan 14, 1973 03:14:21');
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime 'Mon May  1 00:30:30 1995');
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime 'epoch');
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime 'infinity');
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime '-infinity');
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime 'May 10, 1947 23:59:12');

-- 查询插入的数据
SELECT '' AS eight, * FROM ABSTIME_TBL;

-- 清理环境
drop table ABSTIME_TBL;