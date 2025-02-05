-- @testpoint: 使用rownum查询分区表数据
-- @owner: jikang

--step1:创建分区表 expect:成功
drop table if exists t_rownum_partition_0325;
create table t_rownum_partition_0325(id int,name text)
partition by range(id);
create table p1 partition of t_rownum_partition_0325
    for values from ('0') to ( '5' );
create table p2 partition of t_rownum_partition_0325
    for values from ('5') to ( '101' );


--step2:向表插入数据 expect:成功
insert into  t_rownum_partition_0325 values(generate_series(1,100));

--step3:使用rownum查询表数据 expect:成功
select rownum,id from t_rownum_partition_0325 where id <10;

--step4:清理环境 expect:成功
drop table if exists t_rownum_partition_0325;
