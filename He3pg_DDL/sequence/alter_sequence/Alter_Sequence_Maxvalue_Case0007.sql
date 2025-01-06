
-- @testpoint:7.测试修改序列没有最大值，部分测试点合理报错

--step1:创建普通序列，最小值为1,起始值为3，步长为-2，最大值为3，其他属性默认;expect:成功
drop sequence if exists seqopengauss_alter_sequence_maxvalue_case0007_1;
create sequence seqopengauss_alter_sequence_maxvalue_case0007_1 minvalue 1 increment 2 start 1 maxvalue 3;

--step2:查看当前序列最大值;expect:成功(1 row)
select max_value from seqopengauss_alter_sequence_maxvalue_case0007_1;

--step3:激活当前序列;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0007_1');

--step4:查看设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0007_1');

--step5:查看设置是否生效;expect:报错：error：reached maximum
select nextval('seqopengauss_alter_sequence_maxvalue_case0007_1');

--step6:修改序列没有最大值
alter sequence seqopengauss_alter_sequence_maxvalue_case0007_1 nomaxvalue;

--step7:查看当前序列最大值;expect:成功(1 row)
select max_value from seqopengauss_alter_sequence_maxvalue_case0007_1;

--step8:验证修改是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0007_1');

--step9:验证修改是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_maxvalue_case0007_1');

--step10:清理环境;expect:成功
drop sequence seqopengauss_alter_sequence_maxvalue_case0007_1;