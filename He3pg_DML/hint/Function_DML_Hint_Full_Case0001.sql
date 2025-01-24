-- @testpoint: 索引、视图、约束（违反检查约束，合理报错）
-- @owner: fanfada
drop view if exists hint_index_000000;
drop table if exists hint_index_00000;
create table hint_index_00000
(
    c_id       int,
    c_int      int,
    c_integer  integer,
    c_bool     int,
    c_boolean  int,
    c_bigint   integer,
    c_real     real,
    c_double   real,
    c_decimal  decimal(38),
    c_numeric  numeric(38),
    c_char     char(50) default null,
    c_varchar  varchar(20),
    c_date     date,
    c_datetime date
) partition by range (c_integer);

CREATE TABLE P_20241 PARTITION OF hint_index_00000 FOR VALUES FROM (minvalue ) TO (0);
CREATE TABLE P_20242 PARTITION OF hint_index_00000 FOR VALUES FROM (0) TO (50000);
CREATE TABLE P_20243 PARTITION OF hint_index_00000 FOR VALUES FROM (50000) TO (100000);
CREATE TABLE P_20244 PARTITION OF hint_index_00000 FOR VALUES FROM (100000) TO (maxvalue);

delete from hint_index_00000;
INSERT INTO hint_index_00000
VALUES (20, 0, 10, 1, 0, -1088618496, 500000, 1000, 9, 8, 'a', 'def',
        TO_DATE('2002-03-18', 'YYYY-MM-DD'), TO_DATE('2003-11-25', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (21, 30000, 20000, 0, 1, 30000, 294453248, 0, 2, 9, 'ghi', '2004-05-24',
        TO_DATE('2010-08-08', 'YYYY-MM-DD'), TO_DATE('1995-08-08', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (22, 12, 20000, 1, 1, 0, 1, 10, 3000,  0, 'ekb', 'eekbvumxm',  TO_DATE('1995-08-08', 'YYYY-MM-DD'),
        TO_DATE('2009-11-25', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (23, -1294729216, -1349124096, 1, 1, 1421737984, 10, 20000, 2,  3000, 'b', '%b%',
        TO_DATE('1880-08-08', 'YYYY-MM-DD'), TO_DATE('2009-11-08', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (24, -1485242368, -480182272, 1, 0, 3000, 1000, 0, 12, 1000, '2005-09-02', 'q',
        TO_DATE('2002-05-09', 'YYYY-MM-DD'), TO_DATE('2005-08-06', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (25, 1000, 0, 1, 0, 4, 20000, 3000, -1371799552,  3, 'def', 'abc',
        TO_DATE('2009-02-10', 'YYYY-MM-DD'), TO_DATE('2001-05-14', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (26, 1, 10, 1, 0, 1971322880, 11, 30000, 0,  9, 'abc', '_a_%',
        TO_DATE('2002-12-07', 'YYYY-MM-DD'), TO_DATE('2000-07-02', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (27, 1199702016, 10, 0, 1, 500000, -1063911424, 12, 0,  5, 'abcdef', 'a',
        TO_DATE('2009-04-08', 'YYYY-MM-DD'), TO_DATE('2010-08-08', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (28, 5, 30000, 1, 1, 14, 500000, 5, 292421632,  13, 'c', 'mab', TO_DATE('2006-02-08', 'YYYY-MM-DD'),
        TO_DATE('2000-08-08', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (29, 1000, 500000, 1, 0, 1221525504, 20000, 2077491200, 13, 40000, '', '2003-07-06 21:08:14',
        TO_DATE('2000-04-20', 'YYYY-MM-DD'), TO_DATE('2008-01-02', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (30, 1000, 500000, 1, 0, 1221525504, 20000, 2077491200, 13,  40000, 'abcdefgaaaaaaaaa', '2003-07-06 21:08:14',
        TO_DATE('2000-04-20', 'YYYY-MM-DD'), TO_DATE('2008-01-02', 'YYYY-MM-DD'));
INSERT INTO hint_index_00000
VALUES (31, 1000, 500000, 1, 0, 1221525504, 20000, 2077491200, 13, 40000, null, '2003-07-06 21:08:14',
        TO_DATE('2000-04-20', 'YYYY-MM-DD'), TO_DATE('2008-01-02', 'YYYY-MM-DD'));

create index hint_index_00000_idx1 on hint_index_00000(c_integer)  ;
alter table hint_index_00000 add constraint hint_unique1 unique (c_integer,c_id);

create view hint_index_000000 as select c_integer,c_varchar,c_date from hint_index_00000;

drop table if exists hint1_index_00000;
create table hint1_index_00000
(
    id       int not null,
    c_intger integer,
    c_char   char(10)
)PARTITION BY RANGE (c_intger);

CREATE TABLE hint1_index_00000_P_20241 PARTITION OF hint1_index_00000 FOR VALUES FROM (MINVALUE) TO (2018);
CREATE TABLE hint1_index_00000_P_20242 PARTITION OF hint1_index_00000 FOR VALUES FROM (2018) TO (2019);
CREATE TABLE hint1_index_00000_P_20243 PARTITION OF hint1_index_00000 FOR VALUES FROM (2019) TO (2020);
CREATE TABLE hint1_index_00000_P_20244 PARTITION OF hint1_index_00000 FOR VALUES FROM (2020) TO (2050);

insert into hint1_index_00000 values(1,1000,1000);
insert into hint1_index_00000 values(2,2000,1000);
insert into hint1_index_00000 values(3,2001,null);
insert into hint1_index_00000 values(4,2002,'a');


drop table if exists hint2_index_00000;
create table hint2_index_00000
(customer_id integer,
cust_first_name  varchar(20) not null,
cust_last_name   varchar(20) not null,
credit_limit integer
);
insert into hint2_index_00000 values (1, 'li', 'adjani', 100);
insert into hint2_index_00000 values (2, 'li', 'alexander', 2000);
insert into hint2_index_00000 values (3, 'li', 'altman', 5000);


drop table if exists t_hint;
create table t_hint (fint1 int, fint2 int, fstr1 varchar(128), fstr2 varchar(128));
create index t_hint_idx1 on t_hint(fint1) ;
create index t_hint_idx2 on t_hint(fint2) ;
create index t_hint_idx3 on t_hint(fstr1);
create index t_hint_idx4 on t_hint(fstr2);

insert into t_hint values(1, 2, 'a', 'aa');
insert into t_hint values(2, 4, 'b', 'bb');
insert into t_hint values(3, 6, 'c', 'cc');
insert into t_hint values(4, 8, 'd', 'dd');
insert into t_hint values(5, 10, 'e', 'ee');

drop table if exists t1_hint;

create table t1_hint (fint11 int, fint22 int, fstr11 varchar(128), fstr22 varchar(128));
create index t1_hint_idx1 on t1_hint(fint11);
create index t1_hint_idx2 on t1_hint(fint22);
create index t1_hint_idx3 on t1_hint(fstr11);
create index t1_hint_idx4 on t1_hint(fstr22);

insert into t1_hint values(1, 2, 'a', 'aa');
insert into t1_hint values(2, 4, 'b', 'bb');
insert into t1_hint values(3, 6, 'c', 'cc');
insert into t1_hint values(4, 8, 'd', 'dd');
insert into t1_hint values(5, 10, 'e', 'ee');
drop table if exists t1_hint;
