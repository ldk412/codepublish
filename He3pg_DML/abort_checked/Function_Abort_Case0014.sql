
-- @testpoint: 修改表后回滚

--step1：创建表；expect：成功
DROP TABLE IF EXISTS  T_ABORT_014 CASCADE;
DROP TABLESPACE IF EXISTS TS_ABORT_014;
DROP SCHEMA IF EXISTS joe CASCADE;
CREATE TABLE T_ABORT_014
(
    W_WAREHOUSE_SK            INTEGER               PRIMARY KEY CHECK (W_WAREHOUSE_SK > 0),
    W_WAREHOUSE_ID            CHAR(16)              NOT NULL,
    W_WAREHOUSE_NAME          VARCHAR(20)           CHECK (W_WAREHOUSE_NAME IS NOT NULL),
    W_WAREHOUSE_SQ_FT         INTEGER                       ,
    W_STREET_NUMBER           CHAR(10)                      ,
    W_STREET_NAME             VARCHAR(60)                   ,
    W_STREET_TYPE             CHAR(15)                      ,
    W_SUITE_NUMBER            CHAR(10)                      ,
    W_CITY                    VARCHAR(60)                   ,
    W_COUNTY                  VARCHAR(30)                   ,
    W_STATE                   CHAR(2)                       ,
    W_GMT_OFFSET              DECIMAL(5,2)
);
--step2：创建模式与表空间；expect：成功
CREATE SCHEMA joe;
CREATE TABLESPACE TS_ABORT_014 RELATIVE LOCATION 'tablespace/tablespace_14';
--step3：开始事务；expect：成功
START TRANSACTION;
--step4：修改表；expect：成功
ALTER TABLE T_ABORT_014 ADD W_GOODS_CATEGORY varchar(30);
SELECT * FROM T_ABORT_014;
--step5：回滚事务；expect：成功
ABORT;
SELECT * FROM T_ABORT_014;
--step6：开始事务；expect：成功
START TRANSACTION;
--step7：修改表；expect：成功
ALTER TABLE T_ABORT_014 ADD CONSTRAINT W_CONSTR_KEY4 CHECK (W_STATE IS NOT NULL);
select conname from pg_constraint where conname = 'w_constr_key4';
--step8：回滚事务；expect：成功
ABORT  WORK;
select conname from pg_constraint where conname = 'w_constr_key4';
--step9：开始事务；expect：成功
START TRANSACTION;
--step10：修改表；expect：成功
ALTER TABLE T_ABORT_014 ALTER COLUMN W_STREET_NAME TYPE varchar(100);
ALTER TABLE T_ABORT_014 ALTER COLUMN W_GMT_OFFSET SET NOT NULL;
--step11：回滚事务；expect：成功
ABORT TRANSACTION;
SELECT * FROM T_ABORT_014;
--step12：开始事务；expect：成功
START TRANSACTION;
--step13：修改表；expect：成功
ALTER TABLE T_ABORT_014 SET TABLESPACE TS_ABORT_014;
SELECT DISTINCT(tablename),tablespace FROM pg_tables WHERE tablename = 't_abort_014';
--step14：回滚事务；expect：成功
ABORT;
SELECT DISTINCT(tablename),tablespace FROM pg_tables WHERE tablename = 't_abort_014';
--step15：开始事务；expect：成功
START TRANSACTION;
--step16：修改表；expect：成功
ALTER TABLE T_ABORT_014 SET SCHEMA joe;
SELECT DISTINCT(tablename),schemaname FROM pg_tables WHERE schemaname = 'joe';
--step17：回滚事务；expect：成功
ABORT;
SELECT DISTINCT(tablename),schemaname FROM pg_tables WHERE tablename = 't_abort_014';
--step18：开始事务；expect：成功
START TRANSACTION;
--step19：修改表；expect：成功
ALTER TABLE T_ABORT_014 RENAME TO T_ABORT_014_01;
SELECT  relname FROM PG_CLASS WHERE relname IN('t_abort_014','t_abort_014_01');
--step20：回滚事务；expect：成功
ABORT;
SELECT  relname FROM PG_CLASS WHERE relname IN('t_abort_014','t_abort_014_01');
--step21：开始事务；expect：成功
START TRANSACTION;
--step22：修改表；expect：成功
ALTER TABLE T_ABORT_014 DROP COLUMN W_STREET_NAME;
SELECT * FROM T_ABORT_014;
--step23：回滚事务；expect：成功
ABORT;
SELECT * FROM T_ABORT_014;
--step24：清理环境；expect：成功
DROP SCHEMA IF EXISTS  joe CASCADE;
DROP TABLE  T_ABORT_014 ;
DROP TABLESPACE IF EXISTS TS_ABORT_014;



