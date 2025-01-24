-- @testpoint: 同一个表之间使用full outer join语句查询
-- @owner: fanfada
--建表
drop table if exists all_datatype_table;
create table all_datatype_table
(
    id       int not null,
    c_intger integer,
    c_char   char(10)
)PARTITION BY RANGE (c_intger);

CREATE TABLE P_20241 PARTITION OF all_datatype_table FOR VALUES FROM (MINVALUE) TO (2018);
CREATE TABLE P_20242 PARTITION OF all_datatype_table FOR VALUES FROM (2018) TO (2019);
CREATE TABLE P_20243 PARTITION OF all_datatype_table FOR VALUES FROM (2019) TO (2020);
CREATE TABLE P_20244 PARTITION OF all_datatype_table FOR VALUES FROM (2020) TO (2050);
--插入数据
insert into all_datatype_table
values (1, 1000, 1000);
insert into all_datatype_table
values (2018, 2000, 1000);
insert into all_datatype_table
values (2019, 2001, null);
insert into all_datatype_table
values (2022, 2002, 'a');
--full outer join语句查询
select *
from all_datatype_table t1
         full outer join all_datatype_table t2 on t1.id = t2.id
where t1.id < 10;
--删除表
drop table all_datatype_table;
