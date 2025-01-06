
-- @testpoint:11.异常测试：修改起始值小于最小值，部分测试点合理报错

--step1:创建一个普通序列，起始值为1，最大值为3，最小值为-1，步长为-2，其他属性默认;expect:成功(1 row)
drop large sequence if exists seqopengauss_alter_sequence_start_case0011_1;
create large sequence seqopengauss_alter_sequence_start_case0011_1 maxvalue 3 minvalue -1 increment -2 start 1;

--step2:查看设置是否生效;expect:成功(1 row)
select start_value from information_schema.sequences where sequence_name='seqopengauss_alter_sequence_start_case0011_1';

--step3:修改序列起始值为-3;expect:报错：ERROR
alter large sequence seqopengauss_alter_sequence_start_case0011_1 start -3;

--step4:查看修改是否生效;expect:成功(1 row)
select start_value from information_schema.sequences where sequence_name='seqopengauss_alter_sequence_start_case0011_1';

--step5:将序列重新开始;expect:成功
alter large sequence seqopengauss_alter_sequence_start_case0011_1 restart;

--step6:验证实际起始值是否已经修改;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_start_case0011_1');

--step7:清理环境:expect:成功(1 row)
drop large sequence seqopengauss_alter_sequence_start_case0011_1;