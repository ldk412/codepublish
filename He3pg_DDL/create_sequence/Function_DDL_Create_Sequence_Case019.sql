-- @owner: lvweijie
-- @testpoint: 创建递减序列，指定NOMAXVALUE/NO MAXVALUE，使用select nextval()查询序列值，从-1开始递减;创建成功并查询成功

--step1:创建递减序列1，指定nomaxvalue expect:成功
drop sequence if exists s_ddl_sequence_019_01;
create sequence s_ddl_sequence_019_01 nomaxvalue increment by -5;

--step2:调用nextval函数多次查询序列1值 expect:从-1开始以步长5递减
select nextval('s_ddl_sequence_019_01');
select nextval('s_ddl_sequence_019_01');

--step3:创建递增序列2，指定no maxvalue expect:成功
drop sequence if exists s_ddl_sequence_019_02;
create sequence s_ddl_sequence_019_02 no maxvalue increment by -5;

--step4:调用nextval函数多次查询序列2值 expect:从-1开始以步长5递减
select nextval('s_ddl_sequence_019_02');
select nextval('s_ddl_sequence_019_02');

--step5:清理环境
drop sequence if exists s_ddl_sequence_019_01;
drop sequence if exists s_ddl_sequence_019_02;