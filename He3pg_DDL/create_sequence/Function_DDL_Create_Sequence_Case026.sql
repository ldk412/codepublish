-- @owner: lvweijie
-- @testpoint: 创建递增序列,声明cycle，指定maxvalue，多次调用select nextval()，在返回结果达到maxvalue后继续调用;创建并查询成功

--step1:创建递增序列,声明cycle，指定maxvalue expect:成功
drop sequence if exists s_ddl_sequence_026;
create sequence s_ddl_sequence_026 start 0 minvalue -1 maxvalue 6 increment by 2 cycle;

--step2:多次调用nextval函数查询序列值，在返回结果达到maxvalue后继续调用 expect:从0开始以步长2递增到6后重新从-1开始以步长2递增
select nextval('s_ddl_sequence_026');
select nextval('s_ddl_sequence_026');
select nextval('s_ddl_sequence_026');
select nextval('s_ddl_sequence_026');
select nextval('s_ddl_sequence_026');
select nextval('s_ddl_sequence_026');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_026;