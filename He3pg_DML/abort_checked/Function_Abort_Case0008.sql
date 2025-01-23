-- @testpoint: 创建分区表后回滚，合理报错
-- @owner: fanfada

--step1：开始事务；expect：成功
DROP TABLE IF EXISTS T_ABORT_008_01 CASCADE;
DROP TABLE IF EXISTS T_ABORT_008_02 CASCADE;
DROP TABLE IF EXISTS T_ABORT_008_03 CASCADE;
DROP TABLE IF EXISTS T_ABORT_008_04 CASCADE;
START TRANSACTION;

--step2：创建分区表；expect：成功
CREATE TABLE T_ABORT_008_01
(
    WR_RETURNED_DATE_SK      INTEGER,
    WR_RETURNED_TIME_SK      INTEGER,
    WR_ITEM_SK               INTEGER NOT NULL,
    WR_REFUNDED_CUSTOMER_SK  INTEGER,
    WR_REFUNDED_CDEMO_SK     INTEGER,
    WR_REFUNDED_HDEMO_SK     INTEGER,
    WR_REFUNDED_ADDR_SK      INTEGER,
    WR_RETURNING_CUSTOMER_SK INTEGER,
    WR_RETURNING_CDEMO_SK    INTEGER,
    WR_RETURNING_HDEMO_SK    INTEGER,
    WR_RETURNING_ADDR_SK     INTEGER,
    WR_WEB_PAGE_SK           INTEGER,
    WR_REASON_SK             INTEGER,
    WR_ORDER_NUMBER          BIGINT  NOT NULL,
    WR_RETURN_QUANTITY       INTEGER,
    WR_RETURN_AMT            DECIMAL(7, 2),
    WR_RETURN_TAX            DECIMAL(7, 2),
    WR_RETURN_AMT_INC_TAX    DECIMAL(7, 2),
    WR_FEE                   DECIMAL(7, 2),
    WR_RETURN_SHIP_COST      DECIMAL(7, 2),
    WR_REFUNDED_CASH         DECIMAL(7, 2),
    WR_REVERSED_CHARGE       DECIMAL(7, 2),
    WR_ACCOUNT_CREDIT        DECIMAL(7, 2),
    WR_NET_LOSS              DECIMAL(7, 2)
) partition by range (WR_RETURNED_DATE_SK);

create table T_T_ABORT_008_01_p1 partition of T_ABORT_008_01 for values from (MINVALUE ) to (2450815);
create table T_T_ABORT_008_01_p2 partition of T_ABORT_008_01 for values from (2450815 ) to (2451179);
create table T_T_ABORT_008_01_p3 partition of T_ABORT_008_01 for values from (2451179 ) to (2451544);
create table T_T_ABORT_008_01_p4 partition of T_ABORT_008_01 for values from (2451544 ) to (2451910);
create table T_T_ABORT_008_01_p5 partition of T_ABORT_008_01 for values from (2451910 ) to (2452275);
create table T_T_ABORT_008_01_p6 partition of T_ABORT_008_01 for values from (2452275 ) to (2452640);
create table T_T_ABORT_008_01_p7 partition of T_ABORT_008_01 for values from (2452640 ) to (2453005);
create table T_T_ABORT_008_01_p8 partition of T_ABORT_008_01 for values from (2453005 ) to (MAXVALUE);

CREATE TABLE T_ABORT_008_02
(
    time_id       DATE,
    channel_id    CHAR(1)
)
    PARTITION BY RANGE (time_id);

-- 创建分区
CREATE TABLE T_ABORT_008_02_p1 PARTITION OF T_ABORT_008_02
    FOR VALUES FROM ('2019-01-01') TO ('2019-02-01');

CREATE TABLE T_ABORT_008_02_p2 PARTITION OF T_ABORT_008_02
    FOR VALUES FROM ('2019-02-01') TO ('2019-03-01');


CREATE TABLE T_ABORT_008_03
(
    col1 int,
    col2 int
)
    partition by list (col1);

create table T_ABORT_008_03_p1 partition of T_ABORT_008_03 for values in (2000);
create table T_ABORT_008_03_p2 partition of T_ABORT_008_03 for values in (3000);
create table T_ABORT_008_03_p3 partition of T_ABORT_008_03 for values in (4000);
create table T_ABORT_008_03_p4 partition of T_ABORT_008_03 for values in (5000);


create table T_ABORT_008_04
(
    col1 int,
    col2 int
)
    partition by hash (col1);

-- 创建分区 p1
CREATE TABLE T_ABORT_008_04_p1 PARTITION OF T_ABORT_008_04
    FOR VALUES WITH (MODULUS 2, REMAINDER 0);

-- 创建分区 p2
CREATE TABLE T_ABORT_008_04_p2 PARTITION OF T_ABORT_008_04
    FOR VALUES WITH (MODULUS 2, REMAINDER 1);


--step3：查看分区表；expect：成功
SELECT *
FROM T_ABORT_008_01;
SELECT *
FROM T_ABORT_008_02;
SELECT *
FROM T_ABORT_008_03;
SELECT *
FROM T_ABORT_008_04;

--step4：回滚； expect：成功
rollback;

--step5：查看分区表；expect：失败
SELECT *
FROM T_ABORT_008_01;
SELECT *
FROM T_ABORT_008_02;
SELECT *
FROM T_ABORT_008_03;
SELECT *
FROM T_ABORT_008_04;

--step6：清理环境     expect：成功
DROP TABLE IF EXISTS T_ABORT_008_01;
DROP TABLE IF EXISTS T_ABORT_008_02;
DROP TABLE IF EXISTS T_ABORT_008_03;
DROP TABLE IF EXISTS T_ABORT_008_04;
