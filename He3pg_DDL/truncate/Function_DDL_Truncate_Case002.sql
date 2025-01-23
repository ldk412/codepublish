-- @testpoint: truncate only 表名
-- @owner: fanfada

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_002_01,t_ddl_truncate_002_02;
create table t_ddl_truncate_002_01 (c_int int);
insert into t_ddl_truncate_002_01 values(1),(10);

--step2:创建子表并复制源表数据 expect:成功
create table t_ddl_truncate_002_02 (like t_ddl_truncate_002_01) ;
insert into t_ddl_truncate_002_02 (select * from t_ddl_truncate_002_01);

--step3:truncate only 表名 expect:成功
truncate only t_ddl_truncate_002_01;

--step4:查询源表,子表数据 expect:源表查询为空,子表查询有数据
select * from t_ddl_truncate_002_01;
select * from t_ddl_truncate_002_02;

--step5:清理环境 expect:成功
drop table if exists t_ddl_truncate_002_01,t_ddl_truncate_002_02;
