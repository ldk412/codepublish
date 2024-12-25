--

-- @testpoint: 创建列存表，指定多个字段，分别创建唯一索引，插入较大量(100W)数据

--step1:创建列存表并分别给每个字段创建唯一索引expect：成功
drop table if exists column_tab46;
create table column_tab46(
name1 varchar,
id1 int,
name2 varchar,
id2 int,
name3 varchar,
id3 int) with(orientation=column);

create unique index column_index46_1 on column_tab46 using btree(name1);
create unique index column_index46_2 on column_tab46 using btree(id1);
create unique index column_index46_3 on column_tab46 using btree(name2);
create unique index column_index46_4 on column_tab46 using btree(id2);
create unique index column_index46_5 on column_tab46 using btree(name3);
create unique index column_index46_6 on column_tab46 using btree(id3);
insert into column_tab46 values('column1_' || generate_series(1,1000000),generate_series(1,1000000),
'column2_' || generate_series(1,1000000),generate_series(1,1000000),'column3_' || generate_series(1,1000000),generate_series(1,1000000));

--step2:更新删除列存表中数据expect：成功
update column_tab46 set id1 = id1 + 1000000;
update column_tab46 set (id1,id2,id3) = (id1+1000000,id2+1000000,id3+1000000);
delete from column_tab46;

--step3:清理环境
drop table column_tab46 cascade;