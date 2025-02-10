
-- @testpoint: jsonb不支持作为分区表的分区键,合理报错
-- @owner: yuchen

--分区表：jsonb不支持作为分区表的分区键
drop table if exists tab1181;
create table tab1181(id int,name varchar,message jsonb)
partition by range(message);

--分区表：jsonb不作为分区表的分区键，分区表创建成功
drop table if exists tab1182;
create table tab1182(id int,name varchar,message jsonb)
partition by range(id);
select * from tab1182 partition (part_1);
select * from tab1182 partition (part_2);
select * from tab1182 partition (part_3);

--清理数据
drop table if exists tab1181;
drop table if exists tab1182;
