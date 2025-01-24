-- @testpoint: not null和partition验证,在插入的分区键未映射到任何表分区时合理报错
-- @owner: jikang
drop table if exists ct_as;
drop table if exists ct_tbl_as;
create table ct_tbl_as(
        c_id int, c_int int, c_integer integer,
        c_real real, c_decimal decimal(38),  c_numeric numeric(38),
        c_char char(50) not null, c_varchar varchar(20), c_varchar2 varchar(4000)

)
PARTITION BY RANGE (c_integer);
create table hash_partition_table_004_01 partition of ct_tbl_as
    for values from ('-100') to ( '0' );
create table hash_partition_table_004_02 partition of ct_tbl_as
    for values from ('1') to ( '10' );
create table hash_partition_table_004_03 partition of ct_tbl_as
    for values from ('11') to ( '20' );
insert into ct_tbl_as  values(1,12,-2,123.63,563.893,852.33,'qwe','ugfd','weewvbgfyui');
insert into ct_tbl_as  values(2,22,8,123.63,563.893,852.33,'qedc','kjjhbn','rtygftyui');
insert into ct_tbl_as  values(3,32,12,123.63,563.893,852.33,'qhfs','ihgd','wertrtgui');
create temporary table ct_as as select c_char c_u,c_varchar2 from ct_tbl_as;
select * from ct_as order by ct_as desc;
--ERROR:  inserted partition key does not map to any table partition
INSERT INTO ct_tbl_as(c_id,c_char) VALUES(31, 100);
drop table if exists ct_as;
drop table if exists ct_tbl_as;
