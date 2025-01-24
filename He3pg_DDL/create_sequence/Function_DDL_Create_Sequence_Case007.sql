-- @owner: lvweijie
-- @testpoint: 创建递减序列指定最小值，使用select nextval()查询序列值，可递减到最小值;成功创建，并查询成功

--step1:创建递减序列指定最小值 expect:成功
drop sequence if exists s_ddl_sequence_007;
create sequence s_ddl_sequence_007 increment by -1 minvalue -5;

--step2:查询序列值 expect:从-1开始递减到-5
select nextval('s_ddl_sequence_007');
select nextval('s_ddl_sequence_007');
select nextval('s_ddl_sequence_007');
select nextval('s_ddl_sequence_007');
select nextval('s_ddl_sequence_007');

--step3:清理环境 expect:成功
drop sequence if exists s_ddl_sequence_007;
