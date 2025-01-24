-- @testpoint: 删除分区表的column_1、column_2列的多列统计信息声明
-- @owner: fanfada

drop table if exists customer_par;
create table customer_par
(
    wr_returned_date_sk     integer,
    wr_returned_time_sk     integer,
    wr_item_sk              integer not null,
    wr_refunded_customer_sk integer
)
    partition by range(wr_returned_date_sk);

create table p1 partition of customer_par for values from (minvalue ) to (2452275);
create table p2 partition of customer_par for values from (2452275 ) to (2452640);
create table p3 partition of customer_par for values from (2452640 ) to (2453000);
create table p4 partition of customer_par for values from (2453000 ) to (maxvalue);

insert into customer_par values(2452260,11,111,1111);
insert into customer_par values(2452530,22,222,2222);
insert into customer_par values(2452700,33,333,3333);
select * from customer_par;
analyze  customer_par (wr_item_sk,wr_refunded_customer_sk);
select * from pg_statistic where starelid = (select oid from pg_class where relname = 'customer_par');
CREATE STATISTICS analyze_002_stats ON wr_item_sk,wr_refunded_customer_sk FROM customer_par;

analyze  customer_par;
select * from pg_statistic where starelid = (select oid from pg_class where relname = 'customer_par');
drop table if exists customer_par;
