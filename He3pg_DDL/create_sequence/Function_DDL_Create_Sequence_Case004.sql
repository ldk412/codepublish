-- @owner: lvweijie
-- @testpoint: 创建递增序列，不指定最小值和start参数，使用select nextval()查询序列值;成功创建

--step1:创建递增序列，不指定最小值和start参数 expect:成功
drop sequence if exists s_ddl_sequence_004;
create sequence s_ddl_sequence_004;

--step2:查询序列值 expect:从1开始以步长1递增
select nextval('s_ddl_sequence_004');
select nextval('s_ddl_sequence_004');
select nextval('s_ddl_sequence_004');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_004;