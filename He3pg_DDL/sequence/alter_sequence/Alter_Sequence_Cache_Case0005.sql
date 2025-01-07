
-- @testpoint:5.测试修改大序列缓存值

--step1:创建一个普通序列，cache值为1，其他属性默认;expect:成功(1 row)
drop large sequence if exists seqopengauss_alter_sequence_cache_case0005_1;
create large sequence seqopengauss_alter_sequence_cache_case0005_1 cache 1;

--step2:查看设置是否生效;expect:成功(1 row)
select cache_value from seqopengauss_alter_sequence_cache_case0005_1;

--step3:修改序列cahce值为1000;expect:成功
alter large sequence seqopengauss_alter_sequence_cache_case0005_1 cache 1000;

--step4:查看修改是否生效;expect:成功(1 row)
select cache_value from seqopengauss_alter_sequence_cache_case0005_1;

--step5:修改序列cahce值为3;expect:成功
alter large sequence seqopengauss_alter_sequence_cache_case0005_1 cache 3;

--step6:查看修改是否生效;expect:成功(1 row)
select cache_value from seqopengauss_alter_sequence_cache_case0005_1;

--step7:清理环境:expect:成功(1 row)
drop large sequence seqopengauss_alter_sequence_cache_case0005_1;