
-- @testpoint: 删除分区表后回滚

--step1：创建分区表     expect：成功
DROP TABLE if exists T_ABORT_016_01 CASCADE;
DROP TABLE if exists T_ABORT_016_02 CASCADE;
DROP TABLE if exists T_ABORT_016_03 CASCADE;
DROP TABLE if exists T_ABORT_016_04 CASCADE;
CREATE TABLE T_ABORT_016_01
(
    WR_RETURNED_DATE_SK       INTEGER                       ,
    WR_RETURNED_TIME_SK       INTEGER                       ,
    WR_ITEM_SK                INTEGER               NOT NULL,
    WR_REFUNDED_CUSTOMER_SK   INTEGER                       ,
    WR_REFUNDED_CDEMO_SK      INTEGER                       ,
    WR_REFUNDED_HDEMO_SK      INTEGER                       ,
    WR_REFUNDED_ADDR_SK       INTEGER                       ,
    WR_RETURNING_CUSTOMER_SK  INTEGER                       ,
    WR_RETURNING_CDEMO_SK     INTEGER                       ,
    WR_RETURNING_HDEMO_SK     INTEGER                       ,
    WR_RETURNING_ADDR_SK      INTEGER                       ,
    WR_WEB_PAGE_SK            INTEGER                       ,
    WR_REASON_SK              INTEGER                       ,
    WR_ORDER_NUMBER           BIGINT                NOT NULL,
    WR_RETURN_QUANTITY        INTEGER                       ,
    WR_RETURN_AMT             DECIMAL(7,2)                  ,
    WR_RETURN_TAX             DECIMAL(7,2)                  ,
    WR_RETURN_AMT_INC_TAX     DECIMAL(7,2)                  ,
    WR_FEE                    DECIMAL(7,2)                  ,
    WR_RETURN_SHIP_COST       DECIMAL(7,2)                  ,
    WR_REFUNDED_CASH          DECIMAL(7,2)                  ,
    WR_REVERSED_CHARGE        DECIMAL(7,2)                  ,
    WR_ACCOUNT_CREDIT         DECIMAL(7,2)                  ,
    WR_NET_LOSS               DECIMAL(7,2)
)
WITH (ORIENTATION = COLUMN,COMPRESSION=MIDDLE)
PARTITION BY RANGE(WR_RETURNED_DATE_SK)
(
        PARTITION P1 VALUES LESS THAN(2450815),
        PARTITION P2 VALUES LESS THAN(2451179),
        PARTITION P3 VALUES LESS THAN(2451544),
        PARTITION P4 VALUES LESS THAN(2451910),
        PARTITION P5 VALUES LESS THAN(2452275),
        PARTITION P6 VALUES LESS THAN(2452640),
        PARTITION P7 VALUES LESS THAN(2453005),
        PARTITION P8 VALUES LESS THAN(MAXVALUE)
);
CREATE TABLE T_ABORT_016_02
(
    prod_id NUMBER(6),
    cust_id NUMBER,
    time_id DATE,
    channel_id CHAR(1),
    promo_id NUMBER(6),
    quantity_sold NUMBER(3),
    amount_sold NUMBER(10,2)
)
PARTITION BY RANGE (time_id)
INTERVAL('1 day')
(
    PARTITION p1 VALUES LESS THAN ('2019-02-01 00:00:00'),
    PARTITION p2 VALUES LESS THAN ('2019-02-02 00:00:00')
);

CREATE TABLE T_ABORT_016_03 (col1 int, col2 int)
partition by list(col1)
(
partition p1 values (2000),
partition p2 values (3000),
partition p3 values (4000),
partition p4 values (5000)
);
create table T_ABORT_016_04 (col1 int, col2 int)
partition by hash(col1)
(
partition p1,
partition p2
);
--step2：开始事务；expect：成功
START TRANSACTION;
--step3：删除表；expect：成功
DROP TABLE T_ABORT_016_01;
DROP TABLE T_ABORT_016_02;
DROP TABLE T_ABORT_016_03;
DROP TABLE T_ABORT_016_04;
SELECT  relname FROM PG_CLASS WHERE relname IN('t_abort_016_01','t_abort_016_02','t_abort_016_03','t_abort_016_04') ORDER BY relname ASC;
--step4：回滚事务；expect：成功
ABORT;
--step5：查看表；expect：成功
SELECT  relname FROM PG_CLASS WHERE relname IN('t_abort_016_01','t_abort_016_02','t_abort_016_03','t_abort_016_04') ORDER BY relname ASC;
--step6：清理环境；expect：成功
DROP TABLE T_ABORT_016_01 CASCADE;
DROP TABLE T_ABORT_016_02 CASCADE;
DROP TABLE T_ABORT_016_03 CASCADE;
DROP TABLE T_ABORT_016_04 CASCADE;
