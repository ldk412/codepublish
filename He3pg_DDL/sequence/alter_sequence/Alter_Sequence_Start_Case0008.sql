
-- @testpoint:8.测试修改序列起始值

--step1:创建一个普通序列，起始值为1，其他属性默认;expect:成功(1 row)
drop large sequence if exists seqopengauss_alter_sequence_start_case0008_1;
create large sequence seqopengauss_alter_sequence_start_case0008_1 start 1;

--step2:查看设置是否生效;expect:成功(1 row)
select start_value from information_schema.sequences where sequence_name='seqopengauss_alter_sequence_start_case0008_1';

--step3:修改序列起始值为5;expect:成功(1 row)
alter large sequence seqopengauss_alter_sequence_start_case0008_1 start 5;

--step4:查看修改是否生效;expect:成功(1 row)
select start_value from information_schema.sequences where sequence_name='seqopengauss_alter_sequence_start_case0008_1';

--step5:将序列重新开始;expect:成功(1 row)
alter large sequence seqopengauss_alter_sequence_start_case0008_1 restart;

--step6:验证实际起始值是否已经修改;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_start_case0008_1');

--step7:清理环境:expect:成功(1 row)
drop large sequence seqopengauss_alter_sequence_start_case0008_1;