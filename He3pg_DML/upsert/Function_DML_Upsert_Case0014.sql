--@owner:huangwei
--  @testpoint:使用insert...update插入两条数据,第一条数据主键列数据已存在，其他列数据不存在;第二条数据主键列数据已存在，其他列数据不存在


--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists upsert1;
create table upsert1(id int primary key,age int,count int);
insert into upsert1 values (1,1,1),(4,4,4);
select * from upsert1;

--step3:update id列为1;expect:duplicate key value violates unique constraint "upsert1_pkey"
insert into  upsert1 values(1,2,3),(4,5,6) ON CONFLICT (id) DO UPDATE SET id=1;

--step4:update id列为4;expect:duplicate key value violates unique constraint "upsert1_pkey"
insert into  upsert1 values(1,2,3),(4,5,6) ON CONFLICT (id) DO UPDATE SET id=4;

--step5:update age为2;expect:成功
insert into upsert1 values(1,2,3),(4,5,6) ON CONFLICT (id) DO UPDATE SET age=2;
select * from upsert1;

--step6:删除数据重新插入;expect:成功
delete from upsert1;
insert into upsert1 values (1,1,1),(4,4,4);

--step7:update age列为5;expect:成功
insert into upsert1 values(1,2,3),(4,5,6) ON CONFLICT (id) DO UPDATE SET  age=5;
select * from upsert1;

--step8:删除数据重新插入;expect:成功
delete from upsert1;
insert into upsert1 values (1,1,1),(4,4,4);

--step9:update age为2，count为3;expect:成功
insert into upsert1 values(1,2,3),(4,5,6) ON CONFLICT (id) DO UPDATE SET  age=2,count=3;
select * from upsert1;

--step10:删除数据重新插入;expect:成功
delete from upsert1;
insert into upsert1 values (1,1,1),(4,4,4);

--step11:update age为5，count为6;expect:成功
insert into upsert1 values(1,2,3),(4,5,6) ON CONFLICT (id) DO UPDATE SET  age=5,count=6;
select * from upsert1;

--step12:清理环境;expect:成功
drop table upsert1;