-- @testpoint: truncate table不加schema约束
-- @owner: fanfada

--step1:建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_004;
create table t_ddl_truncate_004(id int);
insert into t_ddl_truncate_004 values(1),(10);

--step2:truncate table不加schema约束 expect:成功
truncate t_ddl_truncate_004;
select * from t_ddl_truncate_004;

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_004;
