-- @owner: lvweijie
-- @testpoint: 创建递减序列sequence不指定start值，不指定maxvalue，使用select nextval()查询序列值，从-1开始递减;创建并查询成功

--step1:创建递减序列sequence不指定start值，不指定maxvalue expect:成功
drop sequence if exists s_ddl_sequence_025;
create sequence s_ddl_sequence_025 increment by -1;

--step2:调用nextval函数查询序列值 expect:从-1开始以步长1递减
select nextval('s_ddl_sequence_025');
select nextval('s_ddl_sequence_025');
select nextval('s_ddl_sequence_025');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_025;