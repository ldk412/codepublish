-- @owner:ruanxiaodong

-- @testpoint:9.测试修改字段最小值，由小改大

--step1:创建普通序列，最小值为-1,起始值为3，步长为-2，最大值为3，其他属性默认;expect:成功
drop sequence if exists seqopengauss_alter_sequence_minvalue_case0009_1;
create sequence seqopengauss_alter_sequence_minvalue_case0009_1 minvalue -1 increment -2 start 3 maxvalue 3;

--step2:查看序列当前最小值;expect:成功(1 row)
SELECT min_value FROM pg_sequences WHERE schemaname = 'public' AND sequencename =  'seqopengauss_alter_sequence_minvalue_case0009_1';

--step3:激活当前序列;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_minvalue_case0009_1');

--step4:查看设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_minvalue_case0009_1');

--step5:查看设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_minvalue_case0009_1');

--step6:查看设置是否生效;expect:报错：ERROR：reached minimum
select nextval('seqopengauss_alter_sequence_minvalue_case0009_1');

--step7:设置序列当前值为3;expect:成功(1 row)
select setval('seqopengauss_alter_sequence_minvalue_case0009_1',3);

--step8:修改序列最小值为1;expect:成功
alter sequence seqopengauss_alter_sequence_minvalue_case0009_1 minvalue 1;

--step9:查看序列当前最小值;expect:成功(1 row)
SELECT min_value FROM pg_sequences WHERE schemaname = 'public' AND sequencename =  'seqopengauss_alter_sequence_minvalue_case0009_1';

--step10:验证修改是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_minvalue_case0009_1');

--step11:查看设置是否生效;expect:报错：ERROR：reached minimum
select nextval('seqopengauss_alter_sequence_minvalue_case0009_1');

--step12:清理环境;expect:成功
drop sequence seqopengauss_alter_sequence_minvalue_case0009_1;