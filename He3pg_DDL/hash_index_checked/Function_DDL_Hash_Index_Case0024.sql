
-- @testpoint: 哈希索引DML操作测试
-- @owner: yuchen

--step1:创建表;expect:成功
drop table if exists t_hash_index_0049 cascade;
create table t_hash_index_0049(id int, num int, sex varchar default 'male');

--step2:id字段创建hash索引;expect:成功
drop index if exists i_hash_index_0049_01;
create index i_hash_index_0049_01 on t_hash_index_0049 using hash(id);

--step3:表中插入数据;expect:成功
insert into t_hash_index_0049 select random()*10, random()*3, 'XXX' from generate_series(1,50000);

--step4:执行DML操作，执行explain查看是否使用hash索引;expect:使用hash索引
select count(*) from t_hash_index_0049;
delete from t_hash_index_0049 where id = 7 and num = 1;
explain delete from t_hash_index_0049 where id = 7 and num = 1;
explain select count(*) from t_hash_index_0049 where id = 7;
insert into t_hash_index_0049 select 7, random()*3, 'XXX' from generate_series(1,500);

--step5:执行DML操作，执行explain查看是否使用hash索引;expect:不使用hash索引
explain select count(*) from t_hash_index_0049 where num = 10;

--step6:num字段创建hash索引;expect:成功
create index i_hash_index_0049_02 on t_hash_index_0049 using hash (num);

--step7:执行DML操作，explain;expect:扫描hash索引
insert into t_hash_index_0049 select * from t_hash_index_0049 where num = 100;
explain insert into t_hash_index_0049 select * from t_hash_index_0049 where num = 100;
delete from t_hash_index_0049 where id = 5 and num = 2;
explain select count(*) from t_hash_index_0049 where num = 7;
insert into t_hash_index_0049 select 7, random()*3, 'XXX' from generate_series(1,5000);
explain delete from t_hash_index_0049 where num = 6 and id = 5;
update t_hash_index_0049 set id = id*2 where id = 3;
explain update t_hash_index_0049 set id = id*2 where id = 3;
explain update t_hash_index_0049 set id = id*2 where num = 3;

--step8:清理环境;expect:成功
drop table t_hash_index_0049 cascade;
