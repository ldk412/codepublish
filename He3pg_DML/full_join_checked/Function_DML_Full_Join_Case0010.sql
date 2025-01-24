-- @testpoint: 使用join...on语句，on条件为整数和real类型比较，查询成功
-- @owner: fanfada


--建表
drop table if exists zsharding_tbl;
create table zsharding_tbl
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

CREATE TABLE P_20241 PARTITION OF zsharding_tbl FOR VALUES FROM (minvalue ) TO (0);
CREATE TABLE P_20242 PARTITION OF zsharding_tbl FOR VALUES FROM (0) TO (50000);
CREATE TABLE P_20243 PARTITION OF zsharding_tbl FOR VALUES FROM (50000) TO (100000);
CREATE TABLE P_20244 PARTITION OF zsharding_tbl FOR VALUES FROM (100000) TO (maxvalue);
--插入数据
INSERT INTO zsharding_tbl
VALUES (20, 0, 10, 1, 0, -1088618496, 500000, 1000, 9, 8, 'a', 'def',
        TO_DATE('2002-03-18', 'YYYY-MM-DD'), TO_DATE('2003-11-25', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (21, 30000, 20000, 0, 1, 30000, 294453248, 0, 2, 9, 'ghi', '2004-05-24',
        TO_DATE('2010-08-08', 'YYYY-MM-DD'), TO_DATE('1995-08-08', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (22, 12, 20000, 1, 1, 0, 1, 10, 3000,  0, 'ekb', 'eekbvumxm',  TO_DATE('1995-08-08', 'YYYY-MM-DD'),
        TO_DATE('2009-11-25', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (23, -1294729216, -1349124096, 1, 1, 1421737984, 10, 20000, 2,  3000, 'b', '%b%',
        TO_DATE('1880-08-08', 'YYYY-MM-DD'), TO_DATE('2009-11-08', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (24, -1485242368, -480182272, 1, 0, 3000, 1000, 0, 12, 1000, '2005-09-02', 'q',
        TO_DATE('2002-05-09', 'YYYY-MM-DD'), TO_DATE('2005-08-06', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (25, 1000, 0, 1, 0, 4, 20000, 3000, -1371799552,  3, 'def', 'abc',
        TO_DATE('2009-02-10', 'YYYY-MM-DD'), TO_DATE('2001-05-14', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (26, 1, 10, 1, 0, 1971322880, 11, 30000, 0,  9, 'abc', '_a_%',
        TO_DATE('2002-12-07', 'YYYY-MM-DD'), TO_DATE('2000-07-02', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (27, 1199702016, 10, 0, 1, 500000, -1063911424, 12, 0,  5, 'abcdef', 'a',
        TO_DATE('2009-04-08', 'YYYY-MM-DD'), TO_DATE('2010-08-08', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (28, 5, 30000, 1, 1, 14, 500000, 5, 292421632,  13, 'c', 'mab', TO_DATE('2006-02-08', 'YYYY-MM-DD'),
        TO_DATE('2000-08-08', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (29, 1000, 500000, 1, 0, 1221525504, 20000, 2077491200, 13, 40000, '', '2003-07-06 21:08:14',
        TO_DATE('2000-04-20', 'YYYY-MM-DD'), TO_DATE('2008-01-02', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (30, 1000, 500000, 1, 0, 1221525504, 20000, 2077491200, 13,  40000, 'abcdefgaaaaaaaaa', '2003-07-06 21:08:14',
         TO_DATE('2000-04-20', 'YYYY-MM-DD'), TO_DATE('2008-01-02', 'YYYY-MM-DD'));
INSERT INTO zsharding_tbl
VALUES (31, 1000, 500000, 1, 0, 1221525504, 20000, 2077491200, 13, 40000, null, '2003-07-06 21:08:14',
        TO_DATE('2000-04-20', 'YYYY-MM-DD'), TO_DATE('2008-01-02', 'YYYY-MM-DD'));
--查询
select t1.c_integer, t1.c_real, t2.c_integer c1, t2.c_real c2
from zsharding_tbl t1
         full join zsharding_tbl t2 on t1.c_integer = t2.c_real
order by 1, 2, 3, 4;
--删表
drop table if exists zsharding_tbl;
