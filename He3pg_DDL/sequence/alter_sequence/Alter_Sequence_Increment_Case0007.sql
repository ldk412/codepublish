
-- @testpoint:7.测试序列步长由小到大修改

--step1:创建普通序列，步长为-10，其他属性为默认值;expect:成功
drop large sequence if exists seqopengauss_alter_sequence_increment_case0007_1;
create large sequence seqopengauss_alter_sequence_increment_case0007_1 increment -10;

--step2:查看当前序列步长;expect:成功(1 row)
select increment_by from seqopengauss_alter_sequence_increment_case0007_1;

--step3:激活当前序列;expect:成功（1 row)
select nextval('seqopengauss_alter_sequence_increment_case0007_1');

--step4:查看步长设置是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_increment_case0007_1');

--step5:将序列步长修改为9;expect:成功
alter large sequence seqopengauss_alter_sequence_increment_case0007_1 increment 9;

--step6:查看当前序列步长;expect:成功(1 row)
select increment_by from seqopengauss_alter_sequence_increment_case0007_1;

--step7:验证修改是否生效;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_increment_case0007_1');

--step8:清理环境;except:成功
drop large sequence seqopengauss_alter_sequence_increment_case0007_1;