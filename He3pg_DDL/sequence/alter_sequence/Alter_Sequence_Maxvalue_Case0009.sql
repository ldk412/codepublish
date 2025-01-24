-- @owner:ruanxiaodong

-- @testpoint:9.测试修改字段最大值，由大改小

--step1:创建普通序列，最小值为-3,起始值为-3，步长为2，最大值为1，其他属性默认;expect:成功
drop  sequence if exists seqopengauss_alter_sequence_maxvalue_case0009_1;
create  sequence seqopengauss_alter_sequence_maxvalue_case0009_1 minvalue -3 increment 2 start -3 maxvalue 1;

--step2:查看当前序列最大值;expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0009_1';

--step3:激活当前序列;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0009_1');

--step4:查看设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0009_1');

--step5:查看设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0009_1');

--step6:查看设置是否生效;expect:报错：error：reached maximum
select nextval('seqopengauss_alter_sequence_maxvalue_case0009_1');

--step7:设置序列当前值为-3;expect:成功(1 row)
select setval('seqopengauss_alter_sequence_maxvalue_case0009_1',-3);

--step8:修改序列最大值为-1
alter  sequence seqopengauss_alter_sequence_maxvalue_case0009_1 maxvalue -1;

--step9:查看当前序列最大值;expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0009_1';

--step10:验证修改是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0009_1');

--step11:查看设置是否生效;expect:报错：error：reached maximum
select nextval('seqopengauss_alter_sequence_maxvalue_case0009_1');

--step12:清理环境;expect:成功
drop  sequence seqopengauss_alter_sequence_maxvalue_case0009_1;