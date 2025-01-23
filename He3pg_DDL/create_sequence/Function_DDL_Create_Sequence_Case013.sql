-- @owner: lvweijie
-- @testpoint: 创建递减序列，指定最大值n和start参数N，N大于n，合理报错

--step1:创建递减序列，指定最大值n和start参数N，N大于n expect:合理报错
drop sequence if exists s_create_sequence_013;
create sequence s_create_sequence_013 increment by -1 maxvalue -2 start 0;