-- @testpoint: Regress, Function, DDL_ABSTIME
-- @owner: wuxiaofeng
drop table if exists ABSTIME_TBL;
create table ABSTIME_TBL (f1 abstime);

-- 插入当前时间
BEGIN;
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime 'now');
INSERT INTO ABSTIME_TBL (f1) VALUES (abstime 'now');
SELECT count(*) AS two FROM ABSTIME_TBL WHERE f1 = 'now';
END;

-- 清理环境
drop table ABSTIME_TBL;