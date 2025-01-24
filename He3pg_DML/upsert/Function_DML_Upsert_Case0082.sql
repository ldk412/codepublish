--@owner:huangwei
--  @testpoint:建表时指定id列是主键，后修改name列是主键，使用insert..update语句


--预置条件enable_upsert_to_merge为off
drop table if exists mykey_0a;
--建表指定id字段为主键
create table mykey_0a
(
   name varchar(20),
   id int  primary key ,
   address varchar(50)
) ;
--常规insert插入一条数据
insert into mykey_0a values('kihy',5,'jinhua');
select * from mykey_0a;
--使用insert..update语句,主键冲突，故更新name和address值，原数据('kihy',5,'jinhua')修改为('lisa',5,'dalian')
insert into mykey_0a values('lisa',5,'dalian') ON CONFLICT (id) DO UPDATE SET  name='lisa',address='dalian';
select * from mykey_0a;
--删除id列的主键约束
alter table mykey_0a drop constraint mykey_0a_pkey;
--常规插入id已存在的值，合理插入
insert into mykey_0a values('liqi',5,'dalian');
select * from mykey_0a;
--使用insert..update语句，id已存在;expect:there is no unique or exclusion constraint matching the ON CONFLICT specification
INSERT INTO mykey_0a VALUES('funny',5,'qujing') ON CONFLICT (id) DO UPDATE SET name = 'funny';
select * from mykey_0a;
drop table mykey_0a;