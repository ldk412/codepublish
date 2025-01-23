-- @owner: guochongtao
-- @testpoint: list分区表
drop table if exists tp3;
create table tp3
(
    c_id int,
    c_d_id int not null,
    c_w_id int not null,
    c_first varchar(32) not null,
    c_middle char(2),
    c_last varchar(32) not null,
    c_street_1 varchar(40) not null,
    c_street_2 varchar(40),
    c_city varchar(40) not null,
    c_state char(2) not null,
    c_zip char(9) not null,
    c_phone char(32) not null,
    c_since timestamp,
    c_credit char(2) not null,
    c_credit_lim numeric(12,2),
    c_discount numeric(4,4),
    c_balance numeric(12,2),
    c_ytd_payment real not null,
    c_payment_cnt NUMERIC not null,
    c_delivery_cnt BOOLEAN not null,
    c_end date not null,
    c_vchar varchar(1000),
    c_data TEXT,
    c_text BYTEA
) 
partition by list (c_d_id);
CREATE TABLE tp3_part1 PARTITION OF tp3 FOR VALUES IN (1, 2, 3, 4);
CREATE TABLE tp3_part2 PARTITION OF tp3 FOR VALUES IN (5, 6, 7);
CREATE TABLE tp3_part3 PARTITION OF tp3 FOR VALUES IN (8, 9);

DROP TABLE tp3;

