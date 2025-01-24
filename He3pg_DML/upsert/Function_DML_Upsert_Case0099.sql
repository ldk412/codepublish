--@owner:huangwei
--  @testpoint:建表指定主键约束，使用insert..update同一语句，插入两条数据，主键重复


--预置条件enable_upsert_to_merge为off
drop table if exists mykey_3f;
--建表指定id为主键约束
create table mykey_3f
(
   name varchar(20) ,
   id int primary key ,
   address varchar(50)
) ;
--使用insert..update语句插入两行数据，主键重复;expect:ON CONFLICT DO UPDATE command cannot affect row a second time
insert into mykey_3f values('lisa10',2,'yunnan'),('tom',2,'tianjin') ON CONFLICT (id) DO UPDATE SET name='lisa1',address='yunnan';
select * from mykey_3f;
drop table  mykey_3f;
