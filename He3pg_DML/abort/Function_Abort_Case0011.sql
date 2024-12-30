
-- @testpoint: 创建列存表后回滚，合理报错

--step1：开始事务；expect：成功
DROP TABLE if exists T_ABORT_011 CASCADE;
START TRANSACTION;

--step2：创建列存表；expect：成功
CREATE TABLE T_ABORT_011
(
    W_WAREHOUSE_SK            INTEGER               NOT NULL,
    W_WAREHOUSE_ID            CHAR(16)              NOT NULL,
    W_WAREHOUSE_NAME          VARCHAR(20)                   ,
    W_WAREHOUSE_SQ_FT         INTEGER                       ,
    W_STREET_NUMBER           CHAR(10)                      ,
    W_STREET_NAME             VARCHAR(60)                   ,
    W_STREET_TYPE             CHAR(15)                      ,
    W_SUITE_NUMBER            CHAR(10)                      ,
    W_CITY                    VARCHAR(60)                   ,
    W_COUNTRY                  VARCHAR(30)
) WITH (ORIENTATION = COLUMN);

--step3：插入数据；expect：成功
insert into T_ABORT_011 values(01,'0001','abort',00,'0001','tom','01','02','西安','中国');

--step4：查看分区表；expect：成功
SELECT * FROM  T_ABORT_011;

--step5：回滚； expect：成功
ABORT;

--step6：查看分区表；expect：失败
SELECT * FROM  T_ABORT_011;

--step7：清理环境     expect：成功
DROP TABLE if exists T_ABORT_011 CASCADE;


