-- @owner: linruichao
-- @testpoint: drop index concurrently 不支持列存表分区表 合理报错

-- create COLUMN table
DROP TABLE IF EXISTS ddl_index_case0226;
CREATE TABLE ddl_index_case0226(id INT, first_name text, last_name text);

--create  index
create  index  ddl_index_case0226_idx on ddl_index_case0226(id);

--drop index concurrently fail
drop index concurrently ddl_index_case0226_idx;

-- create partition table
DROP TABLE IF EXISTS ddl_index_case0226_par;
CREATE TABLE ddl_index_case0226_par (
    WR_RETURNED_DATE_SK INTEGER,
    WR_RETURNED_TIME_SK INTEGER,
    WR_NET_LOSS DECIMAL(7, 2)
) PARTITION BY RANGE (WR_RETURNED_DATE_SK);

-- create partition
CREATE TABLE ddl_index_case0226_par_p1 PARTITION OF ddl_index_case0226_par  FOR VALUES FROM (MINVALUE) TO (2450815);
CREATE TABLE ddl_index_case0226_par_p2 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2450815) TO (2451179);
CREATE TABLE ddl_index_case0226_par_p3 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2451179) TO (2451544);
CREATE TABLE ddl_index_case0226_par_p4 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2451544) TO (2451910);
CREATE TABLE ddl_index_case0226_par_p5 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2451910) TO (2452275);
CREATE TABLE ddl_index_case0226_par_p6 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2452275) TO (2452640);
CREATE TABLE ddl_index_case0226_par_p7 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2452640) TO (2453005);
CREATE TABLE ddl_index_case0226_par_p8 PARTITION OF ddl_index_case0226_par FOR VALUES FROM (2453005) TO (MAXVALUE);

--create index
create index ddl_index_case0226_par_idx on ddl_index_case0226_par(WR_RETURNED_DATE_SK);

--drop index success
drop index concurrently ddl_index_case0226_par_idx;

--tearDown drop table
DROP TABLE IF EXISTS ddl_index_case0226;
DROP TABLE IF EXISTS ddl_index_case0226_par;

