-- @owner: opentestcase037
-- @date: 2020-07-31
-- @testpoint:正常建行存表（分区表）及数据插入
drop table if exists object_identifier_011;
create table object_identifier_011
(
    c1  OID,
    c2  CID,
    c3  XID,
    c4  TID,
    c5  REGCONFIG,
    c6  REGDICTIONARY,
    c7  REGOPER,
    c8  REGOPERATOR,
    c9  REGPROC,
    c10 REGPROCEDURE,
    c11 REGCLASS,
    c12 REGTYPE,
    c13 INT
) partition by range (c13);

-- 创建分区
create table object_identifier_011_p1 partition of object_identifier_011 for values from (minvalue) to (5000);

create table object_identifier_011_p2 partition of object_identifier_011 for values from (5000) to (10000);

create table object_identifier_011_p3 partition of object_identifier_011 for values from (10000) to (15000);

create table object_identifier_011_p4 partition of object_identifier_011 for values from (15000) to (20000);

create table object_identifier_011_p5 partition of object_identifier_011 for values from (20000) to (25000);

create table object_identifier_011_p6 partition of object_identifier_011 for values from (25000) to (30000);

create table object_identifier_011_p7 partition of object_identifier_011 for values from (30000) to (40000);

create table object_identifier_011_p8 partition of object_identifier_011 for values from (40000) to (maxvalue);

select *
from object_identifier_011;
drop table if exists object_identifier_011;