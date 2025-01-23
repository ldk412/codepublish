-- @owner: lvweijie
-- @testpoint: 创建递减序列sequence不指定start值，指定maxvalue，使用select nextval()查询序列值，从maxvalue开始递减;创建并查询成功

--step1:创建递减序列sequence不指定start值，指定maxvalue expect:成功
drop sequence if exists s_ddl_sequence_023;
create sequence s_ddl_sequence_023 maxvalue 2 increment by -1;

--step2:调用nextval函数查询序列值 expect:从2开始以步长1递减
select nextval('s_ddl_sequence_023');
select nextval('s_ddl_sequence_023');
select nextval('s_ddl_sequence_023');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_023;