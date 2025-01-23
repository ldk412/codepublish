-- @testpoint:right join/left join/inner join /full join，混合使用查询(16张表)，并且不带索引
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
--查询表
select count(*)
from all_datatype_table t1
         right join all_datatype_table t2 on t1.id = t2.id
         inner join all_datatype_table t3 on t1.id = t3.id
         right join all_datatype_table t4 on t1.id = t4.id
         left join all_datatype_table t5 on t1.id = t5.id
         inner join all_datatype_table t6 on t1.id = t6.id
         left join all_datatype_table t7 on t1.id = t7.id
         right join all_datatype_table t8 on t1.id = t8.id
         full outer join all_datatype_table t9 on t1.id = t9.id
         right join all_datatype_table t10 on t1.id = t10.id
         right join all_datatype_table t11 on t1.id = t11.id
         full outer join all_datatype_table t12 on t1.id = t12.id
         right join all_datatype_table t13 on t1.id = t13.id
         full outer join all_datatype_table t14 on t1.id = t14.id
         right join all_datatype_table t15 on t1.id = t15.id
         right join all_datatype_table t16 on t1.id = t16.id;
--删表
drop table if exists all_datatype_table;
