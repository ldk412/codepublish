-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例1：建表并插入数据，成功
-- 创建表 onek 并插入数据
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

-- 创建表 tenk1 并插入数据
DROP TABLE IF EXISTS tenk1;
CREATE TABLE tenk1 (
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

INSERT INTO tenk1 VALUES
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

-- 创建表 person 并插入数据
DROP TABLE IF EXISTS person;
CREATE TABLE person (
    id      int4,
    name    text,
    age     int4,
    address text
);

INSERT INTO person VALUES
    (1, 'Alice', 25, '123 Main St'),
    (2, 'Bob', 30, '456 Elm St'),
    (3, 'Charlie', 35, '789 Oak St'),
    (4, 'David', 40, '321 Pine St'),
    (5, 'Eve', 45, '654 Maple St'),
    (6, 'Frank', 50, '987 Birch St'),
    (7, 'Grace', 55, '123 Spruce St'),
    (8, 'Hannah', 60, '456 Cedar St'),
    (9, 'Ian', 65, '789 Willow St'),
    (10, 'Jack', 70, '321 Poplar St');

