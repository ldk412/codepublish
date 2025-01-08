-- @testpoint: 指定列名，在一条insert语句中插入两列数据

--建表
drop table if exists zsharding_tbl;

create table zsharding_tbl
(
    c_id        int,
    c_int       int,
    c_integer   integer,
    c_bool      int,
    c_boolean   int,
    c_bigint    integer,
    c_real      real,
    c_double    real,
    c_decimal   decimal(38),
    c_number    number(38),
    c_numeric   numeric(38),
    c_char      char(50) default null,
    c_varchar   varchar(20),
    c_varchar2  varchar2(4000),
    c_date      date,
    c_datetime  date,
    c_timestamp timestamp
) PARTITION BY RANGE (c_integer)
(
partition P_20180121 values less than (0),
partition P_20190122 values less than (50000),
partition P_20200123 values less than (100000)
);

create table zsharding_tbl
(
    c_id        int,
    c_int       int,
    c_integer   integer,
    c_bool      int,
    c_boolean   int,
    c_bigint    integer,
    c_real      real,
    c_double    real,
    c_decimal   decimal(38),
    c_numeric   numeric(38),
    c_char      char(50) default null,
    c_varchar   varchar(20),
    c_date      date,
    c_datetime  date,
    c_timestamp timestamp
) PARTITION BY RANGE (c_integer);

-- 创建各个分区
CREATE TABLE zsharding_tbl_p20240121 PARTITION OF zsharding_tbl  FOR VALUES FROM (MINVALUE) TO (0);

CREATE TABLE zsharding_tbl_p20240122 PARTITION OF zsharding_tbl  FOR VALUES FROM (0) TO (50000);

CREATE TABLE zsharding_tbl_p20240123 PARTITION OF zsharding_tbl  FOR VALUES FROM (50000) TO (100000);

CREATE TABLE zsharding_tbl_p20240124 PARTITION OF zsharding_tbl  FOR VALUES FROM (100000) TO (MAXVALUE);

--插入数据
insert into zsharding_tbl(c_id,c_integer) values(1,123);
select * from zsharding_tbl order by 1;
select * from zsharding_tbl_p20240122 order by 1;

--删表
drop table if exists zsharding_tbl;


