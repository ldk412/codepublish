-- @owner: lvweijie
-- @testpoint: 创建递增序列指定最小值和start参数，start参数小于最小值，合理报错

--step1:创建递增序列指定最小值和start参数 expect:合理报错
drop sequence if exists s_create_sequence_008;
create sequence s_create_sequence_008 minvalue 1 start -1;