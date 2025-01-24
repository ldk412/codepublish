--@owner:huangwei
--  @testpoint:建表指定其中一列是唯一约束并加非空约束，唯一约束列常规插入null值,合理报错


drop table if exists mykey_0g;
--建表指定id列是唯一约束
create table mykey_0g
(
   name varchar(20),
   id int unique not null ,
   address varchar(50)
) ;
--常规insert语句插入一条数据，唯一约束列为null值;expect:null value in column "id" of relation "mykey_0g" violates not-null constraint
insert into mykey_0g values('bibly',null,'shenzhen');
select * from mykey_0g;
--常规insert语句插入一条数据，唯一约束列为null值;expect:null value in column "id" of relation "mykey_0g" violates not-null constraint
insert into mykey_0g(name,address) values('lihua1','shenzhen');
select * from mykey_0g;
drop table mykey_0g;