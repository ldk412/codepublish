
-- @testpoint:10.异常测试,部分测试点合理报错

--step1:创建普通序列，步长为1，其他属性为默认值;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_increment_case0010_1;
create large sequence seqopengauss_alter_sequence_increment_case0010_1 increment 1;

--step2:查看当前序列步长;expect:成功(1 row)
select increment_by from seqopengauss_alter_sequence_increment_case0010_1;

--step3:激活当前序列;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_increment_case0010_1');

--step4:查看步长设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_increment_case0010_1');

--step5:修改序列步长为异常字段;expect:报错:ERROR:syntax error
alter large sequence seqopengauss_alter_sequence_increment_case0010_1 increment aaaa;

--step6:查看当前序列步长;expect:成功(1 row)
select increment_by from seqopengauss_alter_sequence_increment_case0010_1;

--step7:验证序列是否正常;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_increment_case0010_1');

--step8:清理环境;except:成功
drop large sequence seqopengauss_alter_sequence_increment_case0010_1;