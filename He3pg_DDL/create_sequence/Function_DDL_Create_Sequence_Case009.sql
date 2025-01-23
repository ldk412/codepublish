-- @owner: lvweijie
-- @testpoint: 创建递增序列，指定nominvalue，不指定start参数，使用select nextval()查询序列值;成功创建并查询成功

--step1:创建递增序列，指定nominvalue，不指定start参数 expect:成功
drop sequence if exists s_ddl_sequence_009;
create sequence s_ddl_sequence_009 nominvalue;

--step2:查询序列值 expect:以步长1从1开始递增
select nextval('s_ddl_sequence_009');
select nextval('s_ddl_sequence_009');
select nextval('s_ddl_sequence_009');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_009;