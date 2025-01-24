-- @owner: lvweijie
-- @testpoint: 创建递增序列指定最小值，使用select nextval()查询序列值,从最小值开始递增;成功创建并查询成功

--step1:创建递增序列指定最小值 expect:成功
drop sequence if exists s_ddl_sequence_006;
create sequence s_ddl_sequence_006 minvalue 5;

--step2:查询序列值 expect:从5开始以步长1递增
select nextval('s_ddl_sequence_006');
select nextval('s_ddl_sequence_006');
select nextval('s_ddl_sequence_006');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_006;