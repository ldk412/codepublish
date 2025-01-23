-- @owner: lvweijie
-- @testpoint: 指定increment为负数,创建sequence，使用select nextval()查询序列值;成功创建

--step1:指定increment为负数，创建sequence expect:成功
drop sequence if exists s_ddl_sequence_003;
create sequence s_ddl_sequence_003 increment by -2;

--step2:查询序列值 expect:从-1开始以步长2递减
select nextval('s_ddl_sequence_003');
select nextval('s_ddl_sequence_003');
select nextval('s_ddl_sequence_003');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_003;