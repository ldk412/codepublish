-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例1：创建表并插入数据，成功
DROP TABLE IF EXISTS onek;
CREATE TABLE onek (
    unique1     int4,
    unique2     int4,
    two         int4,
    four        int4,
    ten         int4,
    twenty      int4,
    hundred     int4,
    thousand    int4,
    twothousand int4,
    fivethous   int4,
    tenthous    int4,
    odd         int4,
    even        int4,
    stringu1    name,
    stringu2    name,
    string4     bpchar
);

INSERT INTO onek VALUES
    (0, 998, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'AAAAAA', 'KMBAAA', 'OOOOxx'),
    (1, 214, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 'BAAAAA', 'GIAAAA', 'OOOOxx'),
    (2, 326, 0, 2, 2, 2, 2, 2, 2, 2, 2, 4, 5, 'CAAAAA', 'OMAAAA', 'OOOOxx'),
    (3, 431, 1, 3, 3, 3, 3, 3, 3, 3, 3, 6, 7, 'DAAAAA', 'PQAAAA', 'VVVVxx'),
    (4, 833, 0, 0, 4, 4, 4, 4, 4, 4, 4, 8, 9, 'EAAAAA', 'BGBAAA', 'HHHHxx'),
    (5, 541, 1, 1, 5, 5, 5, 5, 5, 5, 5, 10, 11, 'FAAAAA', 'VUAAAA', 'HHHHxx'),
    (6, 978, 0, 2, 6, 6, 6, 6, 6, 6, 6, 12, 13, 'GAAAAA', 'QLBAAA', 'OOOOxx'),
    (7, 647, 1, 3, 7, 7, 7, 7, 7, 7, 7, 14, 15, 'HAAAAA', 'XYAAAA', 'VVVVxx'),
    (8, 653, 0, 0, 8, 8, 8, 8, 8, 8, 8, 16, 17, 'IAAAAA', 'DZAAAA', 'HHHHxx'),
    (9, 49, 1, 1, 9, 9, 9, 9, 9, 9, 9, 18, 19, 'JAAAAA', 'XBAAAA', 'HHHHxx');

DROP TABLE IF EXISTS onek2;
CREATE TABLE onek2 (
    unique1     int4,
    unique2     int4,
    two         int4,
    four        int4,
    ten         int4,
    twenty      int4,
    hundred     int4,
    thousand    int4,
    twothousand int4,
    fivethous   int4,
    tenthous    int4,
    odd         int4,
    even        int4,
    stringu1    name,
    stringu2    name,
    string4     bpchar
);

INSERT INTO onek2 VALUES
    (0, 998, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 'AAAAAA', 'KMBAAA', 'OOOOxx'),
    (1, 214, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 'BAAAAA', 'GIAAAA', 'OOOOxx'),
    (2, 326, 0, 2, 2, 2, 2, 2, 2, 2, 2, 4, 5, 'CAAAAA', 'OMAAAA', 'OOOOxx'),
    (3, 431, 1, 3, 3, 3, 3, 3, 3, 3, 3, 6, 7, 'DAAAAA', 'PQAAAA', 'VVVVxx'),
    (4, 833, 0, 0, 4, 4, 4, 4, 4, 4, 4, 8, 9, 'EAAAAA', 'BGBAAA', 'HHHHxx'),
    (5, 541, 1, 1, 5, 5, 5, 5, 5, 5, 5, 10, 11, 'FAAAAA', 'VUAAAA', 'HHHHxx'),
    (6, 978, 0, 2, 6, 6, 6, 6, 6, 6, 6, 12, 13, 'GAAAAA', 'QLBAAA', 'OOOOxx'),
    (7, 647, 1, 3, 7, 7, 7, 7, 7, 7, 7, 14, 15, 'HAAAAA', 'XYAAAA', 'VVVVxx'),
    (8, 653, 0, 0, 8, 8, 8, 8, 8, 8, 8, 16, 17, 'IAAAAA', 'DZAAAA', 'HHHHxx'),
    (9, 49, 1, 1, 9, 9, 9, 9, 9, 9, 9, 18, 19, 'JAAAAA', 'XBAAAA', 'HHHHxx');

-- 创建 int8_tbl 表
DROP TABLE IF EXISTS int8_tbl;
CREATE TABLE int8_tbl (
    q1 int8,
    q2 int8
);

-- 插入测试数据
INSERT INTO int8_tbl VALUES ('  123   ', '  456');
INSERT INTO int8_tbl VALUES ('123   ', '4567890123456789');
INSERT INTO int8_tbl VALUES ('4567890123456789', '123');
INSERT INTO int8_tbl VALUES (+4567890123456789, '4567890123456789');
INSERT INTO int8_tbl VALUES (+4567890123456789, '-4567890123456789');

