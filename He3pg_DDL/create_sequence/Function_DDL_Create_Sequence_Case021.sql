-- @owner: lvweijie
-- @testpoint: 创建递减序列sequence指定start值n，使用select nextval()查询序列值，从n开始递减;创建并查询成功

--step1:创建递减序列sequence指定start值 expect:成功
drop sequence if exists s_ddl_sequence_021;
create sequence s_ddl_sequence_021 maxvalue 3 start 0 increment by -1;

--step2:调用nextval函数查询序列值 expect:从0开始以步长1递减
select nextval('s_ddl_sequence_021');
select nextval('s_ddl_sequence_021');
select nextval('s_ddl_sequence_021');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_021;