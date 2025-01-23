-- @owner: lvweijie
-- @testpoint: 创建递增序列sequence指定start值n，使用select nextval()查询序列值，从n开始递增;创建并查询成功

--step1:创建递增序列sequence指定start值 expect:成功
drop sequence if exists s_ddl_sequence_020;
create sequence s_ddl_sequence_020 start 2;

--step2:调用nextval函数查询序列值 expect:从2开始以步长1递增
select nextval('s_ddl_sequence_020');
select nextval('s_ddl_sequence_020');
select nextval('s_ddl_sequence_020');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_020;