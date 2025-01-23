-- @testpoint: 删除索引后回滚
-- @owner: fanfada

--step1：创建表;expect成功
DROP INDEX IF EXISTS I_ABORT_032_01 CASCADE;
DROP INDEX IF EXISTS I_ABORT_032_02 CASCADE;
DROP TABLE IF EXISTS T_ABORT_032 CASCADE;
CREATE TABLE T_ABORT_032
(
    SM_SHIP_MODE_SK           INTEGER               NOT NULL,
    SM_SHIP_MODE_ID           CHAR(16)              NOT NULL,
    SM_TYPE                   CHAR(30)                      ,
    SM_CODE                   CHAR(10)                      ,
    SM_CARRIER                CHAR(20)                      ,
    SM_CONTRACT               CHAR(20)
) ;
--step2:创建索引;expect:成功
CREATE UNIQUE INDEX I_ABORT_032_01 ON T_ABORT_032(SM_SHIP_MODE_SK);
CREATE INDEX I_ABORT_032_02 ON T_ABORT_032 USING btree(SM_SHIP_MODE_SK);
--step3：查看索引名称;expect：成功
SELECT RELNAME FROM PG_CLASS WHERE RELNAME IN('i_abort_032_01','i_abort_032_02') ORDER BY RELNAME ASC;
--step4：开始事务;expect：成功
START TRANSACTION;
--step5：删除索引;expect：成功
DROP INDEX I_ABORT_032_01;
DROP INDEX I_ABORT_032_02;
SELECT RELNAME FROM PG_CLASS WHERE RELNAME IN('i_abort_032_01','i_abort_032_02') ORDER BY RELNAME ASC;
--step6：回滚事务;expect：成功
rollback;
--step7：查看索引名称;expect：成功
SELECT RELNAME FROM PG_CLASS WHERE RELNAME IN('i_abort_032_01','i_abort_032_02') ORDER BY RELNAME ASC;
--step8：清理环境;expect：成功
DROP INDEX I_ABORT_032_01;
DROP INDEX I_ABORT_032_02;
DROP TABLE T_ABORT_032 CASCADE ;
