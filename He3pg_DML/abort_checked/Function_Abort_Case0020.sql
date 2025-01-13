
-- @testpoint: 删除unlogged表后回滚

--step1：创建unlogged表     expect：成功
DROP TABLE if exists T_ABORT_020 CASCADE;
CREATE UNLOGGED TABLE T_ABORT_020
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
--step2：开始事务；expect：成功
START TRANSACTION;
--step3：删除表；expect：成功
DROP TABLE T_ABORT_020;
SELECT  RELNAME FROM PG_CLASS WHERE RELNAME IN('t_abort_020');
--step4：回滚事务；expect：成功
ABORT;
--step5：查看表；expect：成功
SELECT W_WAREHOUSE_SK FROM  T_ABORT_020;
--step6：清理环境；expect：成功
DROP TABLE T_ABORT_020 CASCADE;
