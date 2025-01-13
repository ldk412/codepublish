-- @owner: opentestcase005
-- @date: 2020/8/19
-- @testpoint: 创建表时加命名constraint定义主键约束,使用insert..update语句插入一条数据,合理报错
-- @modified by opentestcase036 2022/09/27:报错信息变更同步修改用例格式

--step1:创建表样;expect:成功
drop table if exists t_upsert_0076;
create table t_upsert_0076 (id int constraint idx_t_id primary key,name varchar(20) constraint cst_name not null);

--step2:插入数据并查看表样内容;expect:成功
insert into t_upsert_0076 values(1,'rudy');

--step3:查看表样内容;expect:成功
select * from t_upsert_0076;

--step4:使用insert..update语句;expect:合理报错
insert into t_upsert_0076 values(1,'lisa')  ON CONSTRAINT idx_t_id  UPDATE  name='lisa';

--step5:清理环境;expect:成功
drop table t_upsert_0076;

