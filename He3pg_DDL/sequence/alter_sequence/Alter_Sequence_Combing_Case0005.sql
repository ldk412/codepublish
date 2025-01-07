
-- @testpoint:测试序列属性组合修改

--step1:创建一个普通序列，属性默认;expect:成功(1 row)
drop large sequence if exists seqopengauss_alter_sequence_combing_case0005_1;
create large sequence seqopengauss_alter_sequence_combing_case0005_1;

--step2:查看序列当前属性;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0005_1;

--step3:修改序列步长为100，最大值为1000，缓存值为50;expect:成功
alter large sequence seqopengauss_alter_sequence_combing_case0005_1 increment 100 maxvalue 1000 cache 50;

--step4:查看修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0005_1;

--step5:修改序列，最小值为-200，序列循环,起始值为3;expect:成功
alter large sequence seqopengauss_alter_sequence_combing_case0005_1 minvalue -200 cycle start 3;

--step6:查看修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_combing_case0005_1;

--step7:清理环境:expect:成功(1 row)
drop large sequence seqopengauss_alter_sequence_combing_case0005_1;