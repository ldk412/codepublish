-- @owner: lvweijie
-- @testpoint: 不指定increment创建递增sequence，使用select nextval()查询序列值

--step1:不指定increment创建递增sequence expect:成功
drop sequence if exists s_ddl_sequence_001;
create sequence s_ddl_sequence_001 start 1;

--step2:查询序列值 expect:从1开始以步长1递增
select nextval('s_ddl_sequence_001');
select nextval('s_ddl_sequence_001');
select nextval('s_ddl_sequence_001');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_001;