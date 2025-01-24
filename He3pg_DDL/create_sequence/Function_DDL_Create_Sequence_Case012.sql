-- @owner: lvweijie
-- @testpoint: 创建递减序列,指定最大值,使用select nextval()查询序列值,从最大值开始递减；创建成功并查询成功

--step1:创建递减序列,指定最大值 expect:成功
drop sequence if exists s_create_sequence_012;
create sequence s_create_sequence_012 increment by -1 maxvalue 3;

--step2:调用nextval函数查询序列值 expect:从3开始以步长1递减
select nextval('s_create_sequence_012');
select nextval('s_create_sequence_012');
select nextval('s_create_sequence_012');

--step3:清理环境 expect:成功
drop sequence if exists s_create_sequence_012;