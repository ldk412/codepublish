--

-- @testpoint: 创建列存表，指定多个字段，创建组合唯一索引，插入较大量(100W)数据

--step1:创建列存表创建组合唯一索引expect：成功
drop table if exists column_tab47;
create table column_tab47(
name1 varchar,
id1 int,
name2 varchar,
id2 int,
name3 varchar,
id3 int) with(orientation=column);
create unique index column_index47 on column_tab47 using btree(name1,id1,name2,id2,name3,id3);
insert into column_tab47 values('column1_' || generate_series(1,1000000),generate_series(1,1000000),
'column2_' || generate_series(1,1000000),generate_series(1,1000000),'column3_' || generate_series(1,1000000),generate_series(1,1000000));

--step2:更新删除列存表中数据expect：成功
update column_tab47 set id1 = id1 + 1000000;
update column_tab47 set (id1,id2,id3) = (id1+1000000,id2+1000000,id3+1000000);
delete from column_tab47;

--step3:清理环境expect：成功
drop table column_tab47 cascade;