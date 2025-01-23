-- @testpoint: truncate [table] 表名
-- @owner: fanfada

--step1:建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_001;
create table t_ddl_truncate_001(c_int int);
insert into t_ddl_truncate_001 values(1),(10);

--step2:truncate 直接加表名并查询表数据 expect:成功,查询为空
truncate t_ddl_truncate_001;
select * from t_ddl_truncate_001;

--step3:插入数据 expect:成功
insert into t_ddl_truncate_001 values(2),(11);

--step4:truncate table加表名并查询表数据 expect:成功,查询为空
truncate table t_ddl_truncate_001;
select * from t_ddl_truncate_001;

--step5:清理环境 expect:成功
drop table if exists t_ddl_truncate_001;
