-- @owner: lvweijie
-- @testpoint: 创建递增序列，指定最大值，使用select nextval()查询序列值，合理报错

--step1:创建递增序列,指定最大值 expect:成功
drop sequence if exists s_ddl_sequence_011;
create sequence s_ddl_sequence_011 maxvalue 5;

--step2:查询序列值 expect:以步长1从1开始递增到5后调用报错
select nextval('s_ddl_sequence_011');
select nextval('s_ddl_sequence_011');
select nextval('s_ddl_sequence_011');
select nextval('s_ddl_sequence_011');
select nextval('s_ddl_sequence_011');
select nextval('s_ddl_sequence_011');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_011;