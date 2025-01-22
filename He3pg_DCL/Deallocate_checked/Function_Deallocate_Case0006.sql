
-- @testpoint: 对分区表用prepare as执行使用子查询得到的ctid作条件的update语句


--step1:创建分区表;expect:创建成功
drop table if exists t_deallocate_006;
create table t_deallocate_006 (id int, name varchar(100))
partition by range (id);

--step2:插入数据;expect:插入成功
insert into t_deallocate_006 values (1,'a'),(10,'b'),(100,'c');

--step3:查看表数据;expect:查看数据成功
select ctid, * from t_deallocate_006;

--step4:为一个update语句创建一个预备语句，update中的条件语句为子查询得到的ctid;expect:成功
prepare pre_0006 as update t_deallocate_006 set id = id + 1 where ctid = (select ctid from t_deallocate_006 where id=$1) and id=$1;
explain execute pre_0006 (1);

--step5:执行预备语句;expect:成功
execute pre_0006 (1);

--step6:查看表数据;expect:分区1数据update成功
select ctid, * from t_deallocate_006;

--step7:再次更新（id=100分布在第三分区）;expect:成功
execute pre_0006 (100);

--step8:查看表数据;expect:分区3数据update成功
select ctid, * from t_deallocate_006;

--step9:清理环境;expect:成功
deallocate pre_0006;
drop table t_deallocate_006 cascade;
