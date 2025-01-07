
-- @testpoint:测试序列属性组合修改

--step1:创建一个普通序列，属性默认;expect:成功(1 row)
drop large sequence if exists seqopengauss_alter_sequence_combing_case0004_1;
create large sequence seqopengauss_alter_sequence_combing_case0004_1;

--step2:查看序列当前属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0004_1;

--step3:修改序列步长为5，最大值为10;expect:成功
alter large sequence seqopengauss_alter_sequence_combing_case0004_1 increment 5 maxvalue 10;

--step4:查看修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0004_1;

--step5:修改序列，最小值为-20，序列循环;expect:成功
alter large sequence seqopengauss_alter_sequence_combing_case0004_1 minvalue -20 cycle;

--step6:查看修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0004_1;

--step7:修改下一个值为5，缓存值为20;expect:成功
alter large sequence seqopengauss_alter_sequence_combing_case0004_1 restart 5 cache 20;

--step8:查看修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0004_1;

--step9:清理环境:expect:成功(1 row)
drop large sequence seqopengauss_alter_sequence_combing_case0004_1;