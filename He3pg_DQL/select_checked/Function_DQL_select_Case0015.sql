
-- @testpoint: DQL语法，与union结合进行查询
-- @owner: yuchen

drop table if exists all_datatype_tbl01;
drop table if exists all_datatype_tbl02;
create table all_datatype_tbl01(c_id integer,c_boolean boolean,c_integer integer,c_bigint bigint);
create table all_datatype_tbl02(c_id integer,c_boolean boolean,c_integer integer,c_bigint bigint);

--expect:成功
insert into all_datatype_tbl01(c_id) values(123),(456),(789),(654),(321);
insert into all_datatype_tbl01(c_boolean) values(true),(false),(true),(true),(null);
insert into all_datatype_tbl01(c_integer) values(-100),(100),(-2147483648),(2147483647),(null);
insert into all_datatype_tbl01(c_bigint) values(-100),(100),(-9223372036854775808),(9223372036854775807),(null);

--expect:成功
insert into all_datatype_tbl02(c_id) values(1234),(456),(789),(654),(4321);
insert into all_datatype_tbl02(c_boolean) values(true),(false),('yes'),('no'),(null);
insert into all_datatype_tbl02(c_integer) values(-100),(100),(-214),(214),(null);
insert into all_datatype_tbl02(c_bigint) values(-100),(100),(-922),(922),(null);

--expect:成功
drop table if exists datatype_tbl4;
create table datatype_tbl4 as select c_id,c_integer,null null_add1 from all_datatype_tbl01 union select distinct c_id,c_integer,null null_add2 from all_datatype_tbl02;

--expect:成功
select * from  datatype_tbl4 order by 1,2;

drop table all_datatype_tbl01;
drop table all_datatype_tbl02;
drop table datatype_tbl4;
