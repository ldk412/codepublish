-- @owner: cr13
-- @date: 2023-02-18
-- @testpoint: 使用rownum查询分区表数据

--step1:创建分区表 expect:成功
drop table if exists t_rownum_partition_0325;
create table t_rownum_partition_0325(id int,name text)
partition by range(id)
(
    partition p1 values less than(5),
    partition p2 values less than(maxvalue));

--step2:向表插入数据 expect:成功
insert into  t_rownum_partition_0325 values(generate_series(1,100));

--step3:使用rownum查询表数据 expect:成功
select rownum,id from t_rownum_partition_0325 where id <10;

--step4:清理环境 expect:成功
drop table if exists t_rownum_partition_0325;
