-- @testpoint:视图与同义词的交互，合理报错
--step1:建表并插入数据 
drop table if exists t_ddl_view_0035_01,t_ddl_view_0035_02 cascade; 
create table t_ddl_view_0035_01 (id int); 
create table t_ddl_view_0035_02 (more varchar(20)); 
insert into t_ddl_view_0035_01 values(1); 
insert into t_ddl_view_0035_02 values('test'); 
--step2:创建视图 
drop view if exists v_ddl_view_0035; 
create view v_ddl_view_0035 as select * from t_ddl_view_0035_01; 
--step3:创建与视图同名同义词，合理报错
drop synonym if exists v_ddl_view_0035; 
create synonym v_ddl_view_0035 for t_ddl_view_0035_02 ; 
--step4:清理环境 
drop table if exists t_ddl_view_0035_01,t_ddl_view_0035_02 cascade;