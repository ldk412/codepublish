--@owner:huangwei
--  @testpoint:建表指定其中一列是唯一约束，冲突使用insert...update语句并添加EXCLUDED关键字

--预置条件enable_upsert_to_merge为off
drop table if exists mykey_0i;
--建表指定id列是唯一约束
create table mykey_0i
(
   name varchar(20),
   id int unique ,
   address varchar(50)
) ;
--常规insert语句插入一条数据('bibly',1,'shenzhen')
insert into mykey_0i values('bibly',1,'shenzhen');
select * from mykey_0i;
--唯一列冲突使用insert...update..EXCLUDED语句插入一条数据('lisa1',1,'yunnan'），update 唯一约束id列
insert into mykey_0i values('lisa1',1,'yunnan') ON CONFLICT (id) DO UPDATE SET id=EXCLUDED.id;
---唯一列冲突使用insert...update..EXCLUDED语句插入一条数据('dadong',1,'yunnan'），update name列,原有数据('bibly',1,'shenzhen')更改为('dadong',1,'shenzhen')
insert into mykey_0i values('dadong',1,'yunnan') ON CONFLICT (id) DO UPDATE SET name=EXCLUDED.name;
select * from mykey_0i;
--唯一列冲突使用insert...update..EXCLUDED语句插入一条数据('dadong',1,'yunnan'），update address列,数据('dadong',1,'shenzhen')更改为('dadong',1,'yunnan')
insert into mykey_0i values('dadong',1,'yunnan') ON CONFLICT (id) DO UPDATE SET address=EXCLUDED.address;
select * from mykey_0i;
drop table mykey_0i;

