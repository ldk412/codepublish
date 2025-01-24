--@owner:huangwei
--  @testpoint:建表指定其中一列是唯一约束，唯一约束列常规插入重复值，合理报错


drop table if exists mykey_0e;
--建表指定id列是唯一约束
create table mykey_0e
(
   name varchar(20),
   id int unique ,
   address varchar(50)
) ;
--常规insert语句插入两条唯一约束列相同值;expect:合理报错duplicate key value violates unique constraint "mykey_0e_id_key"
insert into mykey_0e values('lihua',1,'shenzhen'),('lihua1',1,'shenzhen');
select * from mykey_0e;
drop table mykey_0e;