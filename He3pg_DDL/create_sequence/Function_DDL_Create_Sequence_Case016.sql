-- @owner: lvweijie
-- @testpoint: 创建递减序列，不指定最大值，使用select nextval()查询序列值，从-1开始递减;成功创建，并查询成功

--step1:创建递减序列 expect:成功
drop sequence if exists s_ddl_sequence_016;
create sequence s_ddl_sequence_016 increment by -5;

--step2:调用nextval函数查询序列值 expect:从-1开始以步长5递减
select nextval('s_ddl_sequence_016');
select nextval('s_ddl_sequence_016');

--step3:清理环境
drop sequence if exists s_ddl_sequence_016;