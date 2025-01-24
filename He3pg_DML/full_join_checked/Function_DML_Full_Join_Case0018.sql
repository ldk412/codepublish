-- @testpoint: join...on语句，条件为between和not in，查询成功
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
insert into all_datatype_table values(1,1000,1000);
insert into all_datatype_table values(2,2000,1000);
insert into all_datatype_table values(3,2001,null);
insert into all_datatype_table values(4,2002,'a');
--查询
select * from all_datatype_table t1 join all_datatype_table t2 on t1.c_intger between '1000' and 2000 and t2.c_intger not in(2001,1002) order by 1,2,3,4,5,6;
--清理环境
drop table if exists all_datatype_table;
