-- @testpoint: alter table only (tbname) 清空分区表数据
-- @owner: fanfada

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_006_01,t_ddl_truncate_006_02;
create table t_ddl_truncate_006_01
(
    c_int int
) partition by range (c_int);

create table P_20241 partition of t_ddl_truncate_006_01 for values from (minvalue) to (3);
create table P_20242 partition of t_ddl_truncate_006_01 for values from (3) to (maxvalue);

insert into t_ddl_truncate_006_01 values (generate_series(1,6));

--step2:创建子表并复制源表数据 expect:成功
create table t_ddl_truncate_006_02 (like t_ddl_truncate_006_01 including constraints) ;
insert into t_ddl_truncate_006_02 (select * from t_ddl_truncate_006_01);

--step3:alter table only (tbname) 清空分区表数据 expect:成功
TRUNCATE TABLE P_20241;

--step4:查询源表,子表数据 expect:源表p2分区数据为0,子表p2分区数据存在
select * from t_ddl_truncate_006_01;
select * from t_ddl_truncate_006_02;

--step5:清理环境 expect:成功
drop table if exists t_ddl_truncate_006_01,t_ddl_truncate_006_02;
