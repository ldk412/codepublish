
-- @testpoint: 创建unlogged表后回滚，合理报错

--step1：开始事务；expect：成功
DROP TABLE IF EXISTS T_ABORT_012 CASCADE;
START TRANSACTION;

--step2：创建unlogged表；expect：成功
CREATE UNLOGGED TABLE T_ABORT_012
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
    W_COUNTY                  VARCHAR(30)                   ,
    W_STATE                   CHAR(2)                       ,
    W_ZIP                     CHAR(10)                      ,
    W_COUNTRY                 VARCHAR(20)                   ,
    W_GMT_OFFSET              DECIMAL(5,2)
);

--step3：插入数据；expect：成功
insert into T_ABORT_012 values(01,'0001','abort',00,'0001','tom','01','02','西安','中国');

--step4：查看分区表；expect：成功
SELECT * FROM  T_ABORT_012;

--step5：回滚； expect：成功
ABORT;

--step6：查看分区表；expect：失败
SELECT * FROM  T_ABORT_012;

--step7：清理环境     expect：成功
DROP TABLE if exists T_ABORT_012 CASCADE;


