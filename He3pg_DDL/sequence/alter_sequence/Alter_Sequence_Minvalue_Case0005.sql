-- @owner:ruanxiaodong

-- @testpoint:5.异常测试:修改最小值大于当前值，部分测试点合理报错

--step1:创建普通序列，最小值为-1,起始值为1，步长为-2，最大值为3，其他属性默认;expect:成功
drop sequence if exists seqopengauss_alter_sequence_minvalue_case0005_1;
create sequence seqopengauss_alter_sequence_minvalue_case0005_1 minvalue 1 increment -2 start 1 maxvalue 3;

--step2:查看序列当前最小值;expect:成功(1 row)
SELECT min_value FROM pg_sequences WHERE schemaname = 'public' AND sequencename =  'seqopengauss_alter_sequence_minvalue_case0005_1';

--step3:修改最小值为2;expect:报错:ERROR
alter sequence seqopengauss_alter_sequence_minvalue_case0005_1 minvalue 2;

--step4:激活当前序列;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_minvalue_case0005_1');

--step5:修改最小值为2;expect:报错:ERROR
alter sequence seqopengauss_alter_sequence_minvalue_case0005_1 minvalue 2;

--step6:查看序列当前最小值;expect:成功(1 row)
SELECT min_value FROM pg_sequences WHERE schemaname = 'public' AND sequencename =  'seqopengauss_alter_sequence_minvalue_case0005_1';

--step7:清理环境;expect:成功
drop sequence seqopengauss_alter_sequence_minvalue_case0005_1;