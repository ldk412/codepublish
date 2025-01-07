
-- @testpoint:4.异常测试：修改cache不为1后，修改序列属性

--step1:创建一个普通序列，cache值为1，其他属性默认;expect:成功(1 row)
drop sequence if exists seqopengauss_alter_sequence_cache_case0004_1;
create sequence seqopengauss_alter_sequence_cache_case0004_1 cache 10;

--step2:激活序列;expect:成功(1 row)
select nextval('seqopengauss_alter_sequence_cache_case0004_1');

--step3:修改序列步长值为5;expect:成功
alter sequence seqopengauss_alter_sequence_cache_case0004_1 increment 5;

--step4:查看修改是否生效;expect:成功(1 row)
select increment_by from seqopengauss_alter_sequence_cache_case0004_1;

--step5:查看序列是否正常;expect:成功，但是值出现空洞
select nextval('seqopengauss_alter_sequence_cache_case0004_1');

--step6:清理环境:expect:成功(1 row)
drop sequence seqopengauss_alter_sequence_cache_case0004_1;